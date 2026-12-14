Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282102;
	b=jsUlmU6enNAzX6EBfmzDza7v8x1jpnEy1+1UQ03mRelvygBC6e3orX2crNInPCQo7sC/
	 W48biAWpYVlE01hcKYDlT2RnurHwrOUslpDY06wpGOIfWqlo2Wq2LcDDplA0fc3E8U9Ec
	 s2KCrb9RSBfnCWsStpnwWuOp/yh5XehrO5RLMBBnAebLKHm/C1TR/yukXpPxEQRk24Unr
	 4G0L2RllHlEupg0R6xLI9ktTr2FAXaR4fNevn+sMEjLbzcZCpsJAn/FCO7L5axz8IvtYT
	 KK7bhEbkUQqxpsW3LukQVfnp6Qz/Mx3Yo2Ir+FCa/mjOry3MakESOhtPbtpojoqO21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qjlyo39c62/k7s7hbj7bvRAXS3vHzJQ3tOXQ8otwXTo=;
	b=2+Je/0AYILMVXQUIW5hTL3b9tttHnMRg2GAkRiUWFfrbk+eJku0yvlZN9h+hTjcf+Olf
	 5fN6gHO8Iw2yqAEIPf1zAGgzR8gbiSveZrh8jtWKzupQm9s8Ib6DhDZgkHtoXzoNwuBCA
	 y8FjkORbKqtExz5BrR6Q6VxZ5Ho3jj7khG0tDmaMI2VTR64OTjhhiF4VKg5rJe0xCphr2
	 yglwrlHfg3jOc/lG6nlNtY0lzpFgcr1XZuzZkroNn/IpMXag47pLPC7uANiUwWB5LSpyd
	 zCIM9HOfaVHLsPQwqh9RF6qI4Xh5P12VCujAYwgGzFCtLBMurC0MBt0Uk7cdT/J0wtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=z3C6iQxg;
	arc=none smtp.remote-ip=209.85.210.97
Received: from mail-ot1-f97.google.com (mail-ot1-f97.google.com [209.85.210.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A12F606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A12F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=z3C6iQxg
Received: by mail-ot1-f97.google.com with SMTP id 46e09a7af769-843cf077f10so4796456a34.1
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282100; x=1797886900; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qjlyo39c62/k7s7hbj7bvRAXS3vHzJQ3tOXQ8otwXTo=;
        b=z3C6iQxg0TsZySoPeDlf4bMWCk3xA+SevsF9GBQOaBvqhw8FXH55gnjA+b3In6TNNx
         nw3LK6nEXv0vlG3/gRXTRqNnJlmP94JiUL0XQIolJSBmTmpOj+9K+WNvnm2au0p2To6j
         hS/mbYAkUHx11reCO48qaT8j6GR96X8KeVob4niTKXyYRvEO6nTw3jctyzW93YlzIzuR
         0VyKTQ4QzvJBxDZGERH/q7baXwyRu+pCtAC+5UvQ+DC5+xhdq73VLKyBuzbzK/pSgFEz
         3qVNOY+Vhwxq9UdKMW1A+Ixd2kTF/fZJ/RuEoX+EcOQNRw4kxq+z7xP6uQ8ZGSALKMuM
         p2aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282100; x=1797886900;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjlyo39c62/k7s7hbj7bvRAXS3vHzJQ3tOXQ8otwXTo=;
        b=bo9VmoXn2G/UxWGAvSRn8TkbZ7GYp8fRlMV1sD3k1YSTj5jFHMHS62yCwJ4VaAJfIP
         oG3/V4St99A026VwRXUjF8C1pT5iUfjSOCRUqQ7b83srXpEkZRl3oZgpkDY1VgQWCOH2
         3vl9s3UKlXErteaa+0mSlzCsz+o+GWvzxtwYvv7b5NjMc2X26NRf7m8K0z45ATZxjOrD
         5E0AZ/XazD5CEUjCzeUtn3ok1T4yMG9xFECCBB9p0ZjRNOHIcdtzjGfJwra5BKSHYwbu
         XQrmz35fcsDISv+pfe5rQrpY3+FcOdE4bY24/3s7l4wXjBnaspWtZUwyDTaUSdIfghSB
         TuGw==
X-Forwarded-Encrypted: i=1; AL+hErFiQR1WFql8nBsi4zuzwnV4CoRKI3qKHPtdKxlcv8mgDjeCOEnNeQGNbQFCUsabywuptumiXESQwXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q6ZW2LU7CTg9XULV1XioIEwSw3g+heplVg9znWErJKQiYB3HW
	/tV30KScWZ0/Xp9bw4APQLT6WcxjNlw5ONfJPMCoPN+y2EfCsyWN+yruLTCQfdH+84ZI8gYX6tX
	inXIIQT3z/heM864CSxlxFFXkPhCoXRMXjZIB
X-Gm-Gg: AZFdTZd3KHyu7+EXjoGYhCCbB3Zjvbo+BR8YAfItGf4P9Zoh0QCNz7UYwlrpnrpEK66
	AcvLldOI96+UqANVQBLGKDiQTIbRMvrPJY1U8Lgtco+m3qRzXchzfB64Mfsg0qtCFsOL0UHnj+e
	b30H8PbQHAAJShFOSLRiLnjDedCpLYEF+Te8WeUtPVSdVUflwJaxsgJmnTHN83Hhj9i5LRLVjs1
	NHGNoZrFWDRG+BqB7yfmz3xm9AWIJ8ULEL82G2FAtHnL2eqdwmI6PeZtYm+vd78OHEeV6cJrdIY
	5RKkn1lXw61NXkdkDZlowhMj3c73l4sVkLWkahLCxNSpDhztdo6Y9FKERsS9bBATA8EHxbiJQh0
	QTNK64hui3+jTdbttOvNBFhFcXIXgeOhHyh7+GaA=
X-Received: by 2002:a05:6820:60f:b0:703:38e7:c3e7 with SMTP id 006d021491bc7-71c6239c858mr7211842eaf.44.1797282099707;
        Mon, 14 Dec 2026 13:01:39 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71c5daa8709sm92221eaf.13.2026.12.14.13.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id F3CB13401C9;
	Mon, 14 Dec 2026 13:01:38 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 01/23] NFSv4.2: keep the attribute barrier when
 applying a CLONE reply
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-1-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-1-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209128.3021263.8187600494044371008.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=602;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=Ove/mTVXAFEuaumgV+BCF3hjo755rTUEoKB08as76mw=;
 b=MDX5XdWkdYmXfqXLKVIJjlreeodc7cbjFnN+9ULt/v4vVBUjSqYOBTHCJ62dIqBcmJERYBrZm
 ZUkhz/9Y8aZDJdxP0ZfzlOFlZXUxSUMQpsph2wbSxVW0t0kOAE2vfyz
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:07 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> Commit 23b9cf773211 ("NFS: stamp after the server's ctime following a
> CLONE") applies the CLONE reply with nfs_refresh_inode() instead of
> nfs_post_op_update_inode() when the client holds delegated timestamps,
> so that the reply's ctime doesn't overwrite the client's stamp. But
> nfs_post_op_update_inode() also sets an attribute barrier on the reply,
> and nfs_refresh_inode() doesn't.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
