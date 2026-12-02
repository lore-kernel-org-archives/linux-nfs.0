Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796186149;
	b=XP/xQ4buId/siJ9aPcKWXHQwakUtmOQtODxf+kSiqnoRBfionMHXB9qTHZrm1wNtXEtA
	 1YcKHjbPAx/VEdPNKstF3he62fl67Cfb3i1fFe9z+ErWbmadNq3xlUuFag6RacSXfy0Ej
	 pdx3R0BKUkjEQkiXVHxiYG8IJaFwNRQUGa31P6f6QqSsjovOcXpC5LS5hc/E0M4QIyqsD
	 ehStw0iTx/S8etU2GTw3g2uTbkMuanHjjCzzlfDV+IDBjBOMnF6zJK29O7U/ghxgQzKsY
	 XKY5RngSy2A4dLUZkWgqlBRNYpr6onvUo5XIOVbgLky7AswQnGKq+35Wyi6pL8p+/Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186149;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=5S0th+SuYaiQlQPpXYthG9woG4znXJYUE4RKgYa/kP0=;
	b=oniaWt+/tVQx+VS8VrzwuTZaLWayCwtfLLc9Fd6TsutUeGbDvt6NDP9r/qgqaciyfbyL
	 dUPPi/wy2jWP3rD+mLPbvyuMqazJxUY/0lQKHo98ZQ5WFyqAlppjy2yyK3q1LxlDHHie2
	 4vicHFys3mxlncGVASHI/N0CedKkUBpgeDbyjJFe7Dwgp3IA8HJLuiMIOoQ6+713eNFW+
	 EY7jChe0/CcgHKZvhO8qPS4MyeeZhMuyPCgrDoD6EwHOy5Tgdpo5FyNh88j1v2etnnIIJ
	 2TSuRx5lD6PH4ILfvRzcw/PgXPWIhJgtlYYctwYSH4aJKGht4QOcsQvNWY7YTcCc3vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=VcjAX2JF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.16
Received: from sender5-op-o16.zoho.com (sender5-op-o16.zoho.com [165.173.182.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C023606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 04:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C023606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=VcjAX2JF
ARC-Seal: i=1; a=rsa-sha256; t=1796186142; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bZe5+au3F62l3ihVAa6hwWSZ/xR/cSc2Zh2a9wM2Qxiqf7COL6W7CvxWpXitF7qbmS9DqROcxGj/WyATktDG1tiL7O8MeGglOKhrfiSUSaGy0H32Wylsv0yLUkLb63XMFm+E6euIJN/EyXM4LMaUHohbZ5gtjJEWQmtXaLzt3B8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796186142; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5S0th+SuYaiQlQPpXYthG9woG4znXJYUE4RKgYa/kP0=; 
	b=k912LuStd48wV+woYh0PiQnUS8Z/urxJzIH2X40qw2YJ/izkAbzMJNUNWmiLhXpc/7M6YiJNHzUbA0wla54gGxPvihiMGUULqvcrJz7EmAIac56EnJHow8SOuYWX6zo9FOf5p8QMYMdLiXKTW95OXEQ9u2SR9HNmgskZ820T4dw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=VcjAX2JFR/6aNB//ykv+Gqagk2nYNO4M9dplkOlqUyirdZEKuoCi4IOkZSfmlxsIpFERGI3/1+A1qJWhn2Y1EDorpn1rrv6xizDz3zYqZHejH5cKSxRzltO/0g9nhDxN1R+PL4G0MQwJpMaqM2felVmrdituQMwqdVFUa43Zv3E=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=5S0th+SuYaiQlQPpXYthG9woG4znXJYUE4RKgYa/kP0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796186140081881.4146102779108;
	Tue, 1 Dec 2026 20:35:40 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Nurullah Morshed <nurullah@morshed.eu>
Cc: linux-nfs@vger.kernel.org
Subject: Re: [BUG] NFS: fsc reads return zeroed file tails after short READ replies
Date: Tue,  1 Dec 2026 20:35:36 -0800
Message-ID: <20261202043536.29575-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <YQBP288MB016467ACB8048B62A153F00CBB642@YQBP288MB0164.CANP288.PROD.OUTLOOK.COM>
References: <YQBP288MB016467ACB8048B62A153F00CBB642@YQBP288MB0164.CANP288.PROD.OUTLOOK.COM>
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
X-ZohoMailClient: External

Hi Nurullah

I sent a patch for this:
https://lore.kernel.org/r/20261202042857.29113-1-laveeshb@laveeshbansal.com

Please feel free to test it on your setup.

Thanks
Laveesh
