Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660077;
	b=qTbGHqT7Hp17Azw3pD9/rczyxlhjJQPh4ndLi4wa+vxm4VxeYRWyRu66GYbDsItUEAsi
	 jhjBULVh2WSVgs+gl+sQx6cx7Zna/3oU9Z4CRzgLh7lkfebiwN9QVQi2aUaWSWQdZU77z
	 49JPiDoSeEtsp0zQEQM7epz7mj/IfxCIThtGfwl67Phv5Mz7DA31HmWw5+QzDR+4wPZ1L
	 cAFbTdWwUvuf5MATFWuAkx2SFih3FQL8cqzcEOBKI2anNwl9WuQvfcXRbrc9vGk4NSZ6l
	 CiD2q02KQ/Bza6DgPgwcz3V1ZD7NUZHKIYqbFsZ38aMT/O5ynOdB5CoYywuL26+8SuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
	b=vHFd6xfzy30LLv8sRfRhLh6P9Inoh/LWJfRlTR6mdcQ2dYeQbTjqBc0FqMHx/qHEJnFL
	 qM5C3it2t/kn9IC+TSkyuZIye1UGtiFMAgjuQoPVuOToFRU4lMtALlnNNmSJPMakzyfPM
	 n6a7sabZf7Of1BqzhhjrsmcA93JmYz7z/kZn0H//jaOot28zc+rQDIRV6/i3dIVCSVTl6
	 7fjOWHJTbn9zY+pxQKygZ/lCfe+AkO7VznvFLGeLj2qrck9YGMhHsK5YefkaQUKcsQxRT
	 kAZiBwPcpXrUBG2aE9sKQpG1UEfOmtjUDdF9jHZOIppXPPfcnR1eYG0tAf/thkAQvyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EF0606A684
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EF0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2713734f8f.2
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660075; x=1799264875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=xd0p1ILzQniqsfmjJmQI2Wb2SRzayIXedzrUkPajsUHjqIdZDpqoM/vfYOM9As8zcW
         r8qcQvSB1I7NjBF1wM9Hr9z00scLF7hFgAaLJsJqOe/c+8JgonuGtIUK+Buxr4aYqaY8
         UMrk4OCQus9x6pRuFCRx0HgAuAOtngKmXTMua4YSU5plns2Ei1r6dkcWBCH/om+DhhiJ
         cjYKzUWR9rCsXYGUay2wonEEkQlW2eXVhhLb8gEyO4GSAR4ssPEnputx+wA277SBIWvc
         WCwVV9/DOi+GrwsH28pYdZz++7dQS50wzzuOeHfmUoKOQl5XhnPEsIlUlKMBtC+CG1gV
         xFBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660075; x=1799264875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=B227W+msAKfdCZR5Z+vI3okmEOYM/NMObj5pqMmakkFWky058KX0CR4mNQk0TG6Y8V
         dH/wO8+KYrHsBVdVchtox98lM1m8Mnrnm/6eylMrEcF8Q4cOcCGrJHUNhWjnw1+ZOfwH
         JYMGdxo2os41OjqjjxtMhSKkgQCmDaYMYd3JZeiIBSqCFPmOp25v6IPE/26T2zHBIJRh
         g41iI1n7AMW2dO7FdUiC2mGBq+Z3k2YKFIR62gkPlFju8ZVgyjb6cI73HqlBzRattqQZ
         S+Ldw3gz/wOyit9hJnEM/MAGfV49Qrymeo8uBxZaWwNybqSt6wdVZYeul6Ehc91tatyV
         8sbg==
X-Forwarded-Encrypted: i=1; AL+hErHpzDp3KPiezlG9H6fCtP2NfaacFoZ0b5GxyvAl7ocBnI2kc6RQW2MQIjvzB4QuV5yr7s/55HpdTEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEjekip3PybBavweQbdybAw1zG3QXymISx9tjV/v4Q6zTOiHio
	lqKEKE9SIw0Q2ZdBKqAkzFwPgzxzDE55gSV9eysQaAH7pRMrTixywEwx
X-Gm-Gg: AZFdTZdH7W/PUzBIkbbbkQNHQe4qy+SyIvf7yCZoK4l5pRKi/uUJ2O0EbZ/eAYGgQyF
	yDnXV+9dFajnsy7Pg0DU6lsd4MgIwQJWf3Iud7R4qhURjFvs9ESsOiMzdgk3TL832l3sYVuqp2H
	5s02iGETEkhiQ2eokXmWGw++csqnltq8Tjyi4/ihPV9QKIOjgTPYy5CMAaUn0MEfyGO/nHVwp6q
	vFgxLCTDqnloVVnusj3A2gd/EM3V1yrMcBmuX4agKI2Dmi8GuEjLSrQSucDo9/snp9QPL5zVSGh
	vbbqOcv4Sc+TGZ3xEopRDWpWv2WZ2iEcRft8dUR7WQlJv154JKSg6JIROOq5X6hdMxxO4mUVEiz
	e3wTt/RAC34qHAKNSK/4uvWW7xX7CFEO7ZIk7nRS/UcRQKMF0V5BrfwnEm6MhkzETCGekfuWeMO
	StZcYGJCxn6oJg49ucxxNhGR/oh5w6E/QI1XFDQ5udWAT5VsZNfFb7skKbK7m/1hmWiWx6xWWlD
	tPau0jDJA+1sLhQKSohvS2B0b3PgswnS6qZ8hBIHZss9ikO0hDrMRs8aVmsvx7HlZbY7/iR3c+x
	6lAMguEN826lc3jkSew0gsgoUkGomNu/OvZWikYGPDX3/zzi2DVn09pJa7h5B24vCLs1Gc1qvu7
	olWR07H+o0JcNNiA0JEozNXM0asT+//HPZ0In/knflnkkAQXIIMLJGpnVaYIR8LsYyw==
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr29643139f8f.51.1798660075027;
        Wed, 30 Dec 2026 11:47:55 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:47:54 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: netdev@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	keyrings@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Wang Lei <wang840925@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Steve French <stfrench@microsoft.com>,
	Thorsten Blum <blum@kernel.org>,
	BINAND Nicolas <nibi8z@proton.me>,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
Subject: [PATCH v3 0/2] keys: reject userspace-created dns_resolver and id_resolver keys
Date: Wed, 30 Dec 2026 20:47:41 +0100
Message-ID: <20261230194743.427843-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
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

These two key types run /sbin/request-key for a description chosen by the caller that have no ->vet_description() to restrict who may create the key.

For dns_resolver this lets an unprivileged task in an empty network namespace have a name resolved in init_net and read it back with keyctl().
There was the same fix pattern in 3da1fdf4efbc.

changes in v3:
- shortened commit messages
- publish cache credentials before registering the key type so the new vet_description cant observe a NULL cache during module load

Titouan Ameline de Cadeville (2):
  keys, dns: reject dns_resolver keys not requested by the kernel
  NFSv4: reject id_resolver keys not requested by the idmapper

 fs/nfs/nfs4idmap.c         | 18 ++++++++++++++----
 net/dns_resolver/dns_key.c | 18 ++++++++++++++----
 2 files changed, 28 insertions(+), 8 deletions(-)

-- 
2.51.2

