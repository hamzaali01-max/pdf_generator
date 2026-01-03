
import React, { useState, useEffect } from 'react';
import Header from './components/Header';
import PdfForm from './components/PdfForm';
import PdfPreview from './components/PdfPreview';
import Footer from './components/Footer';
import { PdfData, AppState } from './types';
import { generatePdf } from './services/pdfService';

const App: React.FC = () => {
  const initialData: PdfData = {
    title: '',
    author: '',
    date: new Date().toISOString().split('T')[0],
    content: '',
    footerNotes: ''
  };

  const [state, setState] = useState<AppState>({
    ...initialData,
    isGenerating: false,
    successMessage: null,
    errorMessage: null
  });

  const handleFieldChange = (field: keyof PdfData, value: string) => {
    setState(prev => ({
      ...prev,
      [field]: value,
      successMessage: null,
      errorMessage: null
    }));
  };

  const handleClear = () => {
    setState({
      ...initialData,
      isGenerating: false,
      successMessage: null,
      errorMessage: null
    });
  };

  const handleGenerate = async () => {
    if (!state.title.trim()) {
      setState(prev => ({ ...prev, errorMessage: 'Please enter a document title' }));
      return;
    }
    if (!state.content.trim()) {
      setState(prev => ({ ...prev, errorMessage: 'Please enter some content for your PDF' }));
      return;
    }

    setState(prev => ({ ...prev, isGenerating: true, errorMessage: null }));

    try {
      await new Promise(resolve => setTimeout(resolve, 1000));
      
      await generatePdf({
        title: state.title,
        author: state.author,
        date: state.date,
        content: state.content,
        footerNotes: state.footerNotes
      });

      setState(prev => ({ 
        ...prev, 
        isGenerating: false, 
        successMessage: 'PDF Generated Successfully!' 
      }));

      setTimeout(() => {
        setState(prev => ({ ...prev, successMessage: null }));
      }, 5000);

    } catch (error) {
      setState(prev => ({ 
        ...prev, 
        isGenerating: false, 
        errorMessage: 'Generation failed. Please try again.' 
      }));
    }
  };

  return (
    <div className="relative min-h-screen">
      <div className="max-w-7xl mx-auto px-6">
        <Header />
        
        <main className="grid grid-cols-1 lg:grid-cols-12 gap-12 mt-8 pb-20">
          {/* Left Panel - Inputs */}
          <div className="lg:col-span-5 relative">
            {/* Status Notifications */}
            <div className="absolute -top-12 left-0 w-full px-2 z-50">
              {state.errorMessage && (
                <div className="bg-red-500/90 backdrop-blur-md text-white px-4 py-2 rounded-lg text-sm font-bold flex items-center shadow-lg animate-bounce">
                  <svg className="h-4 w-4 mr-2" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
                  </svg>
                  {state.errorMessage}
                </div>
              )}
              {state.successMessage && (
                <div className="bg-green-500/90 backdrop-blur-md text-white px-4 py-2 rounded-lg text-sm font-bold flex items-center shadow-lg animate-bounce">
                  <svg className="h-4 w-4 mr-2" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M5 13l4 4L19 7" />
                  </svg>
                  {state.successMessage}
                </div>
              )}
            </div>

            <PdfForm 
              data={state}
              onChange={handleFieldChange}
              onGenerate={handleGenerate}
              onClear={handleClear}
              isGenerating={state.isGenerating}
            />
          </div>

          {/* Right Panel - Preview */}
          <div className="lg:col-span-7">
            <PdfPreview data={state} />
          </div>
        </main>

        <Footer />
      </div>
    </div>
  );
};

export default App;
