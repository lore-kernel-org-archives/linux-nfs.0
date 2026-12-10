Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892735;
	b=O2L43D8JNvctYpM9fQ42O2PZ/nO1YcQQ/iD8wjkOfQPWhj7Ly5g5DcIrc4N6xM2IJ4fj
	 khrqWD3VheVeJwfZe8ndOnsnUgKYRKOUsP9zFLZ3oyQP3wC76ZpGitNq13NLWwfxUawpE
	 iN0GSpcQtQAj5c3ie0GKuIFF5LEzTy1TV9uL1NHKDOfqQ7tpc6lVm/zZ4Cg4CFvqKvIHU
	 9QzUrI8fxHru/lmfaVgX4rh7Wxg3zOwgaHLSMjmgoqkkBKWegMbZH8BgJbjb2qkV0Ftfg
	 OhyOIjw5rYHSpHsGWKONCQfK0kHaBLcu3Xs/CpFANptFuqnfaU2L+nxKFHtaAN5bQlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892735;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=myvYIc1Zqb4smWgmiJ3WnYLB/yoJeCsPCL22FpPzxdMxyBMBK1a9sD6NIX3oFKGA7Qvz
	 Dxam1kU7xF9uctbZQ3naNsphHf045DfYf683vdlxUFDYSuabWMYFDJbmO7he7UzOY/GdY
	 pSUGPhIw7KoSlr17T9eVZKTPce/HthP/IvbcyfXaJEZ0fm48NIODMfl6f1HgYm9xr9N1T
	 CZfgzL+xH2u8604IMbEvinCZk/lG6zi5xHXbqlTbR/S0DqnxmKfBFTjVs7h3KddM4sorQ
	 ccXTXbsAN+Ioj5hQMto6wXyF5vd6+yHICE/WeSDzUjGIqJ0vZkcCYbesDBtvTPgUdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=JjvvRy0Z;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=PuaoO0rY;
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A649606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 08:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A649606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=JjvvRy0Z;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=PuaoO0rY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796892734;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=JjvvRy0ZIFXhTARrrmusYKVtXOkG7SOkYULtvpiNiiDJUbV6/G3KfDk/Z/ezKuo0
	ZfbCZ/JBeNhXp2XrgrtDMEGzBuwcoAxYOf4E8ahKcGM8QbTfEyfXiuQ4457pjxPSk4u
	/GY4NrLgoQWhposWNU6Eo8vJH7CelWZhJK1OYSzcqjj8ZecQZcZ4AkG8aTlkAvVmL9b
	kmG8ZZgWXwdbBS/rXT4zkNjElCdcQODJDg/ANGg63ieShdqnUFnL1kFjsNJGWAGATeY
	yfexx8byrL9IwoXRMYtt9jRJ5Ow2/0QWjWLVfaPmTqB9tPHrFYOxrIpZbOIhVRO+DVW
	uzFCe0n5hw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796892734;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=PuaoO0rY043DV7uQn+DLtZ5pvL3F9OjK1RC5AhVI/FYC+fcmlqwkJIX22WVONgaR
	ijQL40nUHWz0FeEpeq8Wn11mNX/ANjCyqpPQ2UMz29ErYuduOpE5EK/jS49fZcC6dgO
	byD7kMIL88Tw6oBx424/NAQq2PXWk5MRWEEFQAsI=
From: Customer Care <care@chinamailservice.com>
To: linux-nfs@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f273313-8d320f02-fea3-4796-be75-67429349367e-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:52:14 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8C
