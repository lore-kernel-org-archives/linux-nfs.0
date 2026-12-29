Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512816;
	b=RU4WGb/96rmpCPFhtfCnrbLoIFxpyL3WPvwBY+pHfLGzKV3rUXPeRm9dhDNnjbtwL977
	 X8skpKyJrw+BGChwk6tVdgaLUUF5YT8+IbUVSlE0TviN8kSPwGTwnbGe9sxh4PGNkJ+/V
	 yOTr3DWJn0sF8Y/cLoOC2de5OVgg5JRpKABnjR7mtyUc5KPstMnwHAjz/zXqfVexd1top
	 nVUIZX2gc5nvos6pYX9mzpaU+MroxSsb+CjjRpm3j6qDWmyXrIms5lJ6NO5kHaQgBqjYI
	 3u9tbLPAnu3/6PxALVOLvT6sOTBBPVd9XTjQ3lJ1wYmlFg+BNffsj22VuG7x0vtd+ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=fSJWeLnJWIohIVv7kUO5Lb4FTNGZBljbOd3e2q4bijs=;
	b=RE0RTKpD4q9jcNeQRrumVPBZ5ZLc2lEDLizQcsAQEHvTjmlSYUPJFVgjdd7dpSOWnVPK
	 TJfhINrUEalbwp8CTohuWjj4ZoqUXS5G+tZy+OFnD4UjOF6JcDUKaxBTezbn84/v6CRdY
	 cbmy8p68RkRHBbSJwThZIDp+QzjOopMci42SSJYhqJ66k2rMsbv6F6QQwoQVv+axyLleG
	 2uZjHHTVeLFeIauCdtG+AzBXsXXmkhkLhfcd95BS+MwfFF480cdtrU/WVLveTlRQrqDkx
	 fkBi4quHeLGjouKo6eN0PCSu4bXriYQaeL3KUVkLDNUskzNpzOtbulTvJ3wivtZNaAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXMp7G4Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4510E606A31F
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 02:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4510E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXMp7G4Y
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952e8420bdbso602627285a.2
        for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 18:53:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512815; cv=none;
        d=google.com; s=arc-20260327;
        b=TSKVdjrL1MbZcLLFRCGhvqqY1s2NcYijF3QPZfxSB9UmFcAu93zCbPQLjrSsoM0huS
         pWw1wwdOpOHHNrh4ctHLuPLELK1TsTt//UIrikTO8aMthP2nfv+327PQvYNRAa257xZy
         fSGdqZy8m+M1h1DYnPPCbwdUtRMO2nvtQVjE6s4x7hdq/Gy11Ct/DI4KrF+aT/GUh2hs
         iMg8aK8MI7ZER6sVnr+3NF2N9kmRE3tNKOmcpEYwshoJwyWcl2q38RIlW39wSQLsbrJ9
         ymTFg2WNtrTIXR8Hpy5rpwrIFm43zeSq/O26qemvG4ZR0x/zOpD9saK9Tw7CgrNTGrqj
         ae3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fSJWeLnJWIohIVv7kUO5Lb4FTNGZBljbOd3e2q4bijs=;
        fh=Mys3y4MwsHRytUQMpdfGBn3oGRYLcLloxNwkFYMYMmg=;
        b=ZM/AUWdCFnf8rbTTNEa7mptVhu7Y+FBQvNj7KWJeVjBCYw8IG+T7RDT4xGPuVlHi8X
         TTvDs097zFmK/UUjPcmEtmJ326EsL6wae65N5Te3/t4oxbXRvJyDD37LgvVQ48YQ46z1
         59cAcohINrRQNM/d/fifFhjdzr/Owj8tO24vdh20flwJhxSf/rTwj3N5JxLMlItEjziZ
         zs544gpzPhXD9Tcu13bUnmhen5uc3O30UTti/12Qjxjrh/NnkFaQ5WGi8z6PepZ8JEgP
         2IlM6y/Pr2xuG+2uq9KKxUaiN5x3Zz1KvD0HwGcaYMqOxUYSHeF2LI8pV4gE2ghraf+J
         YwjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512815; x=1799117615; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fSJWeLnJWIohIVv7kUO5Lb4FTNGZBljbOd3e2q4bijs=;
        b=UXMp7G4YGZ8OgeAcuaDd9OmtlX4H79juOlppTtSCr9pm7/DwkFzj/C17DMrBU5YZaE
         tcAdWEAQlDv9Od0/tBP1B3eZRscDs3MXCULuxH2NMa6thdYs1HCfas+AzIgdAbAOVnhj
         aDrqNQncP5QmigbdOAwFgCjgj7Iyxf8TNghpQMUcDR5EZsaKMCrp7YIKb8lHknazg2yT
         blqRGQLGB2YtbWsMnTIQ2ZhdMXCJ+esEwRt7yUO+BclPM5Qvt6PvnsSZ5jNt3wL+b2lv
         0u0vsFJefsFoip28C1PvjQmLdnnseaAFUx+4C7lfzSXfjslPfZgqxJ8JHKlYgvtiUnUR
         1dQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512815; x=1799117615;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSJWeLnJWIohIVv7kUO5Lb4FTNGZBljbOd3e2q4bijs=;
        b=RQKkyb34hPhfBNMX7UJcSPFSn1RZTDCwBWT7wt4S5ekLzMiFiK1CVd0ZHlFEpYKFRF
         tKCipz83BQuRPPOZlIB4fLjT0EjrjmYDigDikQdvsX/aEdFN4NMD/K+6FlO7YkpSgjo7
         7irNwolu7pz7GAfltjhxEsdQO5XWHMV2Xvaetdmvr42R3QbBWIqc6xFaMlhFtuXxKO1R
         2z54Pp8jespT8U5txEB1WcxewQtzn3Rvk6sw4kF+C+CYdxGMyD9BOPqJeQtP0lNoqLl+
         GsyjeGvF2OGpooXHcSrbJ/RHfg8exS/pzx4FUsNPAr0lrkldFwTAwD/w3OsgYUP4mwKK
         ci+w==
X-Gm-Message-State: AB4q+uFqxizMBdtwD1+iEOeo7ymvXdpVFbKSF/rEn/sdCjiH89RAUyqF
	2q0TKj0/yOKDA788JopKVTabwSyDpa0QcH09Q/S8hKg0DIv8PB7T4b2xlzil4hjMel5qDwe9vus
	KBraR5YBuD3+HZDzVgY7ZQ7+ki8FjivQFhQ==
X-Gm-Gg: AZFdTZestQ5c0bHT0Hf4Bj4K9YAed2xouotOyY8n7ttGd26S2yalS1yZxnjGTsxOaM4
	KlGAaPgt4jN4URmaUso+ZmOq7ylEGMGbkDqwAk/uMvJp9tXJqoAL5PSAZA/6eO9+hZpJ8t/qwiD
	t57viHKKQxruKtJOo82yamulDit6r5qO9w/pZsYF4LkwCHVmnM8wYT5T3HP8MdQq2xq9qyC2lnQ
	NNb8WF3oXyeJZgiomdtlPWJ4e/8D1zWUYOl73qQl7xC/bqNd9lMnk3rPPghjyXz4X5WMpE3uoB8
	X6k0zG7GGVZw6ooLsKYNqif74yg8DAywhi9a7Shsj6cEsVvYdfE0HIlptyn2wjuzScHZ5pQkhOt
	DgwdNm8A8gNxT5qUMJecNYNLc5xjpylihNGMBemIxL54vC+RjDHJ4MjtEzZlI
X-Received: by 2002:a05:620a:440f:b0:94c:bf77:50d9 with SMTP id
 af79cd13be357-9562bf0c71dmr3725347085a.18.1798512815171; Mon, 28 Dec 2026
 18:53:35 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Joshuah Hurst <joshhurst@gmail.com>
Date: Tue, 29 Dec 2026 03:52:59 +0100
X-Gm-Features: Aa3M54p0Tcozf3HMp0BV7MmxUSl1mrhh5K4dJapTgrZ3FSJbTyMzJf8mSZuUlYk
Message-ID: <CAEEMktPWiTHE43SLDf5S+2LH_uh5Fao2XnNJFo7DBrhMfgos2A@mail.gmail.com>
Subject: Llinux 7.2 NFSv4.1 client support not working if compiled directly
 into the kernel?
To: linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I compiled the Linux 7.2 kernel with the Debian (make debpkg) target,
but with NFSv4.1 client support directly built into the kernel instead
of being a kernel module, and mounts no longer work.

Can anyone reproduce this?

Josh
