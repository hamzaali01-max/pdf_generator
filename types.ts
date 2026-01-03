
export interface PdfData {
  title: string;
  author: string;
  date: string;
  content: string;
  footerNotes: string;
}

export interface AppState extends PdfData {
  isGenerating: boolean;
  successMessage: string | null;
  errorMessage: string | null;
}
