Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258411;
	b=rfjU+AF+VV+ynSJJbe80TJbQCHPIy78fliBZjrEjB6rnyTOjjiXKXTAXz5U4To5a4TkD
	 ufA9PW04CdhcfKB+nNzPCK3Dzr7suPR3QbLTkpB92y3p/7ELfAtDofwr7sqSVTAon94Ff
	 M6vjk0MJz8NpuhTW081CXv9Rq3Vhl2qpNBUWmhf4NIm9LV9zkdRjSJ8XPCR1Ha3q3bGZG
	 4UdGt6/nHuB0kjEzMQVwvhLjUvQsXl8/QTqXuKexU2eJ8YsBmgXCp/Rjl5kTVo1kCQ+DF
	 RD17i/MB9uUtXWx5Yl2Ow6rSecH1v3vDMNuLAapY3pGXp2r6Or8edUtjbgU3/URaQ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFkXpQMQB5Bif59/7bE7gZKdrB+SUY6Zb353/qxJxVM=;
	b=MbLx6+jBsRl7O9yKBGQ6jAb8PvaIs5BLpoiE7s1un54t3z5V/3hAHAVVxdtvt+dMa66F
	 32DNVBOuO9mkpOtZrZSFH6HSf0W0Gybv4ER/RQHHDAlq3bEzi0aGqolG7jTP0gvaS+dh2
	 vzgRPXUYvrowanXVwn6lJVIcENs47jTUjBt0q/mNeltofFo02B20wbAwtzQ2cIz9i42Ji
	 mf6BnygUlpQrLVjgXgcmStxavfd4tGi8kGnNsocTb+sEF0DOpGUWO0qwBxdtnp8o8aVIi
	 taarm7ce6C/pLr/djjfaCZVFOa9GPd+2Kh/Rjs+SqSV2KdpYBAIOPlSSd+OpAtYCNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=alAnXT5j;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C14606A329
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 14:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=alAnXT5j
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92134c4592dso35988716d6.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 06:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797258404; x=1797863204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFkXpQMQB5Bif59/7bE7gZKdrB+SUY6Zb353/qxJxVM=;
        b=alAnXT5jr6kgWlccug/vUdWIlgpvSLqgLBKlHhMxqkk6xkjzjJ4elDjiunnyyoLq5Z
         PdDjIrs7x+nh8nHtBwY9T9H/sFDP4KV/lVsG5vHaTN6JCLrfKDR9+g470WBcs5L40CkY
         hmy24qIOd6RoYgvn+rM5/rTLsn2P9sZK6v8+p2pfVOBxfNKjACjKWVkFYumtRjr1CimO
         BCbIG6jim08GnnJd1R2eL0GN8NC3x6z4F9RA/KRXFgIg0SDPyhOZy5PEHZy3rWPbEbEt
         yUDbVaoYXIeEv3Nm5nv55mdqU7t4NY2Ddmgg491i5WMGnQVLenqEqQ7mS88YiG5n0RBJ
         F5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258404; x=1797863204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFkXpQMQB5Bif59/7bE7gZKdrB+SUY6Zb353/qxJxVM=;
        b=ROLYGXfXSvpnhGYXHMfnweKYi47Z5tox40TcTYFy700XYndh1BPpc2fPvpwRp0WdaY
         +Mdiu1WqMZo+xAIZCIiQBMC1QujN0L4frC+UAX+r4Li6QxJebtDddIeKW5gEabC+jgfw
         HFKPWry0/slTdmZQCXxYjGDVqJ3P4wTsKqth6w39EgLZSC6M2qz+n1CkLSijW97cPWA2
         vTaD+8WkP6W0fjfExY7q8CLZkybIl1C5FVUTXvFRz46fT9KwY2cr5BRqUfY+Qw2saBHA
         XVn5dFNIHPYnBaRLs8MIxStjYLlGfJT9xKd4qFC78Kr3fFiatLS0N1tb7FXpGkZY7AfW
         rvMA==
X-Forwarded-Encrypted: i=1; AL+hErFmZZF/2sOFTPRoEB6hNbF2FeeCy2ijDIqANNoMNK4sxV5LNR6sRyD9BSSQSLpz1EokH2OsaH4+62U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/FthWvB3Bk2zcJZUqUbEwwrL/GzDydmpsluTg9nHsTbeI8UWH
	zK7cYKocZUrKnpe0cZF+hJbDTPfVXWh3zmLLFXhlIxDPffXDB1//1XjoR4EFqTBfBIM=
X-Gm-Gg: AZFdTZemy9zx0D/KW5knpJZAWWZqS8UC8Meci3+/Wfpgs5WApeOV6WCUjZUvjZDOBJd
	WyB2SPIkJBfHHhpwas3zyrsRuvfuMsaip3HGxsX24eqRNvbUdXLQKo2wCU0PsPsTOP0XC7/EzgX
	5pR9psrDZ6fn5859U824HXKqRKngC/D1mgUF1RoaaPLVwLHdsTWrbaz2ue2G4CeatK7VCsAMH1O
	0FZ7Yv+GabTwM3TR6TdIAiI3dK7mjTzPiIZgnlEBV8LADwZIIc+KRAxoJaPeOfceE2z5AauGVHT
	xCcRHnJD1cWmF5WsbczdeMnJMknMfMYn8HnzmlEe4Pe73hMxIj6MsoJEykFbHklU1GYtLaqugwC
	8Nbg9USct57vXroUGNjV81ZWX05okEQWVbaFHFN8UWUptWO+HVgNcF1rIxaiIMCsV+yxCM3EFst
	jA6Yx9s3M8T1z/Ngy0rEht0nc4EWuII+lH+FF2ewiT3Hp1+D+4I4J6lIHFHmuSoQyXoEA350cXh
	+im7xCYhafoqJX5Qh0iJJ27/qXadTioxIdB18lJO6K1VOt7MzeIvShtPdlktx2/Up+YanVlHnIv
	8t7htM0NukCMmnnUuU+9i45GjnW2mV/fxDSbSjikB8RBj9eoUZ+YZCdtR/GrxqAYQaA/4JCvd1Y
	rsw==
X-Received: by 2002:a05:6214:300e:b0:921:2871:6fef with SMTP id 6a1803df08f44-923fc20e9c0mr128492546d6.45.1797258404519;
        Mon, 14 Dec 2026 06:26:44 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:b94d:e256:b39e:60c1])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407958cc9sm36466206d6.6.2026.12.14.06.26.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 06:26:44 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Subject: Re: [PATCH] SUNRPC: Advance cache readers past oversized upcalls
Date: Mon, 14 Dec 2026 09:26:43 -0500
Message-ID: <20261214142643.89960-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f5d60ea9-406d-4d12-9c48-91559061cd3f@app.fastmail.com>
References: <f5d60ea9-406d-4d12-9c48-91559061cd3f@app.fastmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 13, 2026, at 11:49 AM, Chuck Lever wrote:
> We recently decided to begin the deprecation of rpc.svcgssd support in the
> kernel, since most everyone has converted to gssproxy. I'm inclined to not
> apply this change for that reason.

Understood, thanks. I'll drop this one.

Andrew
