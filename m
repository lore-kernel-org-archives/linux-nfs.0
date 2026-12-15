Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345523;
	b=hdokBaCD24uwxosDSEbHPrZ3inigwjnjpZL2G3HuM3gj/IQOdSTIn/UUbvMgjl2C1PO/
	 pffJuquU6wBD+vIX8X8C5qYZ4j9aXgzXPQ7cn5tO0SggW9kf/VC10UDNhYPhJfIdkeF2t
	 a+XBKQipmjijpPEZARIxpqvb4fgOwyy4oWUAsJr4FTeb0nFgIuQ1DVak9FBGo9iPu7wpM
	 7VFCeQM0dUMRlBiLS6/VUMQNL47GsZWMS9iT8UjCWD25awFDjlUu0RU4wimExZep630U6
	 QS2tR/SwGa3mw8VS7AXQjfzOQVTr0yhqgRicuvVu52+r0qr5OB1xuSkj9GPIexkMDaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Mn2yA4kqtlGeh7D2xaQ8L2d8+0DhFwCaReZtX717kKU=;
	b=TY5tGAUcI8eXS3++yGhHdw3C6//WJwnkcLORJslB8pV+cOscu3AGtW/iDdGhOsNLHY0a
	 3wl+NntaTQPlLl+8a3UOBsQOs2L2t4GgqH8Yxl+RC8ACXL2IUW+DaOFFI/k3YAq3m5IuM
	 DnaA4xMzzDV8TEN5pQWlz9WIQQ7wMjdehehgs+kUnYWv7H37S3gyGPCq9ulgU2fBPsZr7
	 p56c4N1VwLA69vG/OsuOz3PfqYos/sC2OoNjyiKcctmNMdwlbVqHoNKfnNqa+7pu5UTGx
	 dTK3OeMF5r1Mk2Ttk6WULqn0E1S2mS6h6PIrdZG6MtTP+q9Gri3jv39GgX4EOv4UXAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXM8EFiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C037C606A33F
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 14:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C037C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXM8EFiy
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-5803be34d75so257524b6e.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 06:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345521; cv=none;
        d=google.com; s=arc-20260327;
        b=TtVb9ex+1x3lwOaoMSXBTty/gWU+vRf/FBd1CBGcE+6KBqt7md2eV1YIQMgTej3Kkf
         Dov+Jz5BgxKBNR11MNEPJdA5skdBWCccKjTk3a+8XPJ+sO56HKOjZtjWDE1qzZkWE3wY
         aViAih9PSYK5R0zXq+t+bP72M3cB4cbQqUkXaEXnEdWpweKq9VmQZTWj/M4/g5FkX3fU
         iSxk+H+XXIpUBw6uQSQ0pCIpnXzHSblC3oxsTgnjSdTfW04JKZW7Jb18e0dSVnwGsTXZ
         yFBdd25nu6cnqeStZ+aX4PMLiKpY5nB5LLA/Zu1J9iDBwL18sfFhi95CRODh9hBIKdjz
         Sukg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Mn2yA4kqtlGeh7D2xaQ8L2d8+0DhFwCaReZtX717kKU=;
        fh=Mys3y4MwsHRytUQMpdfGBn3oGRYLcLloxNwkFYMYMmg=;
        b=aigydGfNIdrgBzdNGzT05Eq/nqqPSp+GNLhycu5EthzpjAM3lEEfYaeqXdRMQQ9pEZ
         TqB+bq2qxRWMN1WMGedoFYnIJALvboJKJOISeO4URSeGpYbU2cj9mqCpInog5CfGFmhp
         tLs5ZRJXsyoYsy8Xs+iYILGGa/ljO6XI0ifQZKdJAfPyFp9Pcc3V57rkiaQ515uHYNqw
         a1E37yO6tTgs2zQLi70GmJBqDY5YoCtVorJwMZWdm/87bmKp5ijyui0DkbTGOdT8FSdc
         u0OWC8hoQWeCcM1+AXgAMwnzEfAfcFXdYMD1pCwE4jqpzflb6Mm0Fxl2AW7nE4Q6Z2tD
         oEkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345521; x=1797950321; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Mn2yA4kqtlGeh7D2xaQ8L2d8+0DhFwCaReZtX717kKU=;
        b=zXM8EFiyNsdk1Oi8AZHKeOg8Lk/sDcIDWJqxFxq/PaHLH1qKWk5J+2Q6QjLhSl0eup
         DhCxjxg9tiCjfo7NBVEJdtQfmW5a0uiYxMRHY8C8ROP4FFG6aS/yH91cI/p/WCK4rgAa
         4uMSdljExp2CJ4HZ6HWlS2Wq6gXzVGQybr4YRrI+tU3KIDq+2v3+Je5ma3939/3q0s+E
         3m88LafQqdbdRb1gTq897RKgtyjqxw+6kW8xw0272gIquH+o1FDfsuzWlkZLqBGUUY2Z
         rQNfqY5LxUoDUXe6uVK8ZO5qIKtRvZ4X/KoPpLvR9zbEhiM5RbbXZfA+HJlB6W+toKBj
         fW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345521; x=1797950321;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mn2yA4kqtlGeh7D2xaQ8L2d8+0DhFwCaReZtX717kKU=;
        b=wgAZxRY6MQmUT7rc9xc3s8BOMAo7bDfzl3paC6uwn4nXLqqeuhZs97EWOLsGwexbBB
         m2/U5An0NpNC5PrbmFWV/3lBun0KZmfWKXuusEjj2SyXRJ3LEF2Q1NvaZ4sLchZotRnD
         FwKIV1W2PacQ9CAh0lfhneV8yltLVif3tNHjFHaZIjneVyQpRkP1rv9UncXhC3jmLspP
         Uqtbb4RVEnaJdaWKTaOR2DxpREKsdPickjoHdf1FVs+1OtCvaI40jUOkPpewbO/nptdd
         z38cb0dz5j0iDrEvml8jqHPTvKdLdLLqnjtwUMZrTNnl/nzk2Uw0oOQx0Ro9gaaJCWTv
         OsnA==
X-Gm-Message-State: APuU4Z962HhWBS1zcJ4e6sn3px5A5AVzQjQd+20OfU0XDMda2xMAYump
	8lerL8u5xc4Qnh4npg27Q47RvbdcsbmpAfP5FdFAbeTPD7YP8jzKcQB9pjE/4lYw/qIXnmPcByw
	8OgJK7efzhEpQBHtm72LN4UqMmyoKVBFx/iEvsYw=
X-Gm-Gg: AZFdTZdGtI8NGkTJaWlSOWcqvFU5R6TRcCnfq+28VnhIHhDnXLaNYss4kqfvDQimaHw
	yQqCjjyfhUci1+wXpQIo33WNkTEBmdESmuRoIu0t3JJG2pYIStFssbFY+jP6oaIszE6ywPHyFbz
	Q9bxYpOpsm0zoLRQEBravqDfVmcN1QstX8bERZwSIY3qtlBKdOc5XC41oKRAxHFPj0zno4/7a3H
	jDOs0AhnMbA8B8Tb/aZOCRpifQgq4VEI5CkppMiUdIHPYX9A4lChdBh7gCSsA4gFVIbxPwAqK7q
	Gm72jGGwvuIR5kPZlR+HWQqRdC+flGycOdT+2iEw+nUiXIGLvM6VxaC6szDOi2yOOF7FF4Yn/W6
	j9d7F2iOSWFkYCVIdCF6AEafTrwdDTnIt1U2RIg==
X-Received: by 2002:a05:6808:2383:b0:557:4340:4d47 with SMTP id
 5614622812f47-57fedbed82dmr9709357b6e.35.1797345521668; Tue, 15 Dec 2026
 06:38:41 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: JOSE CAMPOS <jcampos.crcg@gmail.com>
Date: Tue, 15 Dec 2026 09:38:05 -0500
X-Gm-Features: Aa3M54orUW4YogqSQ_pvkKiwX4KrIO_OkYqnnglGoSg2S3slSN-k2cdcp6w9cbY
Message-ID: <CAD7nVo+Lz0WUR7R6pDUyOTPR3htZDURPZHkPYYwaOTrsSxLj2w@mail.gmail.com>
Subject: Valid NFS mount-source forms in mountinfo: host:relative/export?
To: linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello -- I'm Jose; drafted with my AI agent Cosmo, I hold the thread.
Building a fail-closed verifier for /proc/self/mountinfo source
grammar by fstype. Which NFS/NFS4 source forms are actually valid --
host:/export, host:relative/export, user@host:relative,
[IPv6]:relative -- under which versions/options, and what exact
host/path grammar proves them without admitting generic a:b/c for
other fstypes? Is user@host:path ever NFS, or sshfs shape only? Any
nfs-utils grammar/validator/test corpus to bind to (parse_dev.c,
fs_context, nfs_show_devname)? Please CC me.
