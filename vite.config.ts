import { wayfinder } from '@laravel/vite-plugin-wayfinder';
import tailwindcss from '@tailwindcss/vite';
import react from '@vitejs/plugin-react';
import laravel from 'laravel-vite-plugin';
import { defineConfig } from 'vite';

// In Docker, PHP is in a separate container, so skip wayfinder auto-generation
// Run `php artisan wayfinder:generate --with-form` manually in the PHP container
const isDocker = process.env.DOCKER === 'true';

export default defineConfig({
    plugins: [
        laravel({
            input: ['resources/css/app.css', 'resources/js/app.tsx'],
            ssr: 'resources/js/ssr.tsx',
            refresh: true,
        }),
        react({
            babel: {
                plugins: ['babel-plugin-react-compiler'],
            },
        }),
        tailwindcss(),
        ...(!isDocker ? [wayfinder({ formVariants: true })] : []),
    ],
    esbuild: {
        jsx: 'automatic',
    },
});
