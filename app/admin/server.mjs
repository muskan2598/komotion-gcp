import { createApp, eventHandler } from 'h3';
import { Firestore } from '@google-cloud/firestore';

const app = createApp();

app.use('/health', eventHandler(() => ({ status: 'ok' })));

app.use('/videos', eventHandler(async () => {
  const db = new Firestore();
  const snap = await db.collection('videos').limit(5).get();
  return { count: snap.size };
}));

const port = process.env.PORT || 8080;
app.listen(port, () => {
  console.log(`Admin server listening on ${port}`);
});
