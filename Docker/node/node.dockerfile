FROM node:25-bullseye

ARG uid=1000
ARG user=superejay

RUN groupmod -g 1001 node && usermod -u 1001 -g 1001 node
RUN useradd -u $uid -d /home/$user $user
RUN mkdir -p /home/$user/.npm && chown -R $user:$user /home/$user

WORKDIR /var/www

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 5173
CMD ["npm", "run", "dev", "--", "--host"]