import Pusher from 'pusher-js';
import Echo from 'laravel-echo';
import {apiRoutes} from "./apiRoutes.js";
window.Pusher = Pusher;

//abandoned

// const echo = new Echo({
//     broadcaster: 'reverb',
//     key: import.meta.env.VITE_REVERB_APP_KEY,
//     wsHost: import.meta.env.VITE_REVERB_HOST,
//     wsPort: import.meta.env.VITE_REVERB_PORT,
//     wssPort: import.meta.env.VITE_REVERB_PORT,
//     forceTLS: false,
//     enabledTransports: ['ws', 'wss'],
//     withCredentials: true,
//     authEndpoint: apiRoutes.authBroadcast
// });
const echo = "abandoned";
export default echo;