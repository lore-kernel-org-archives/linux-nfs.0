Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798878239;
	b=ZL6mwIawviSnw/ssdYa9I/pp769Y6zY+ZPrNG2FRWqS9e3EQT0u4huDzYCDgZH+YXH/O
	 pNHDtNOTLv2ECI4rYR++PxB/fddASUmQjQOBHAzfpYBo7/Tbsb1ljb2QLQr/4AWmc5vPf
	 uUMN9QqH7oQX+hYlIlWw2nK+4TNhMh0U0Y4RN6FEsS6St+rWLIDM7iuX+jBAnoubwrhAc
	 oK+ebpY9P9+b+EoAwKsqcUNf66W7XFd83u9mksQxSNdYpG5Be3VWmJo82/1hJhyLq7uzY
	 XOs7BPdCUo4IVUYiMmXCfBQfTJi9a46bg2+qmW6Kila3wtT1Sqcj6wXQrUwiJSBGzYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EEqZRu4Xg1p4xaDfqWqOcP8xgjX5EP9IgpNWO1qBtLA=;
	b=rllbU1tul211QXZqGoTuQS5TIBCbUaOE3W455HTPotY1pFcrl3P3AOdAVVQL6S6rEzOS
	 x0tgZsd5bDomOQJGrx+znZDnA0VXR92zZ4UINrmHiINlUNRyWYGBTMfKahwGlewQ4P+W/
	 Vhb1Yoj4aoZTva3UOkjRT7Em+LQ0ZmtzzL3zVNgWES0U2n2SgnPm9dy6TtjWPcyRITqUI
	 g/Hw91glqXVZeYfXdNiugtiuEQevhF2msq7E4uyv8S666PHQsmH+kJieZdwpMT1xRfhM/
	 M6KvQPqktZna35eN9Wsiksg3YSPZBQzRTbsRt9tFt8Pd82e69wd0+VfYU9Pq0iwP0aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRg29dlc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BB9606A31F
	for <linux-nfs@vger.kernel.org>; Sat,  2 Jan 2027 08:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRg29dlc
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5690bc00e9so1545188566b.3
        for <linux-nfs@vger.kernel.org>; Sat, 02 Jan 2027 00:23:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798878237; cv=none;
        d=google.com; s=arc-20260327;
        b=HDmVDXu1KgwHEl7viT+NcWWKtiQ/Hzb5ksaxioU3E+/fSjFuxZ/ReO4u875SkzGsSE
         SxItuny8acYi+dJOnuKa4rQKCnP8scLbrSz/dWF7s9qFicjfkmPsKlYSAHJl4iEeaxGY
         XKXIoRcRNkzlTNhzMBvmEXswweUkFw4R23lUfzEKGdTcbEcGiinlhBIwuc2z3ud+Svo1
         FSG1+bN5la6omtIGw09FTZEY1e7Jis3HquLz4GndvmxOYwlWW0z6l8D/2GRTdZv/ULgE
         zrM5mKWqF5ITZAunwREpy3vCw7pDqCgEYEM3SXknw7Jyeq/tpNkBBik+RjzoE75W29iJ
         w1QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EEqZRu4Xg1p4xaDfqWqOcP8xgjX5EP9IgpNWO1qBtLA=;
        fh=4bf/nXQwBUFz7YKvDEkYM2hY7g7m7lWLUgBYqqx02t4=;
        b=DyRGLikWAfpnI4d2/GKuVlFvrhjK73GK5uquT421B8jqzlpd7o5STZXHjP2V2rzAaQ
         8RHwV0JLlUzxXs8Smf400Vw0VJ5evPAgQQLH4Y7dBhCDSbYNo6ngOYKfTC/K/0dZpwq2
         z/1tlKJF5bNqavhBIuL8eNZa9CebWYtyRa1ir9qQQ5CR1u/caQuxjj3Ye6cxbxSrlk2R
         D8uibSjdNx/Y+xE9GzVj2f1HPHcOo12HIeArMe1FAbOWkmACKASb8/0igBvdHIGK2j/3
         v4JcIZpJ7LgfMuVwqbIokvhEFQpPpLZlPIE7JXwH7fDpRMvdCBMBV9HF8UbkG7nZmBgn
         Awfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878237; x=1799483037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EEqZRu4Xg1p4xaDfqWqOcP8xgjX5EP9IgpNWO1qBtLA=;
        b=RRg29dlcS+3sTCeEYMWN7OeSOiZKvR20N0fdMaOlH1vzfBT6gIhXUKeP1nlPmUKUl4
         tH+kxVLyaDc1Q7f5fLyghImeH6rHpqTFpOYAFK7PU1j0l/ERwfFtXnkSHRUbl1pmBrCq
         RRvEoP1j+eZAvGDs9MG1ti847c0jo9aLGtUg4teO3D5KTgiIl19jxYQyKLd3FY9a4cLo
         dmt5HYJqsELL0bpaNyAfFHmqAWVGSWCez8bRvyz1aH5nRJIBsgwTRJSZA2SGHIlBfI4I
         05qLkJsngocQzJBrjNtf0OGSr/n6fE6YM0MPLhQW8oVaMXowjdzbs1AXPLSZGUrExhIU
         Bg2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878237; x=1799483037;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EEqZRu4Xg1p4xaDfqWqOcP8xgjX5EP9IgpNWO1qBtLA=;
        b=NOgsyaJp6E87aRmN6MnaY7gudnCs2t1v1fChVYzuC9x6YPFTlAkhczTnTUVqYixjMj
         aprXFERbiczugNcfpTWEwEaEJ1gX4d8zsqe++zt4FHFqki1AcohbFOtY6B1Jr1GrIOfh
         0tQKrW+AKGgzsvkMXcLrbzeIPuwGjl4tUbsojORGgKh7hS1mqC0n5C46BFy7eYZo9q3a
         8PT+kF1nuUBBIXnJ2XJeWwakZAOOv4dQ8EFasDeQFcKJxpmTJkKM2aCOoiwAq3ZE/zHc
         VcN+4M7gtiKy67MJSNU1S5DlCq3saQg2A1yvIb378EYyWPp/WqYtbJCugwWoispYnNnJ
         Y58Q==
X-Forwarded-Encrypted: i=1; AL+hErGoIWZmf4AY04R5QFHk7daizKM9CVwCmjogLEzLBfKXTIef7pmLh22I++L0Rv65Q/QNlJ1AyFtdL7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpynUH2+2ARcbhW5pJTeEOvGJz/CBBRuL4iGZpOu+sETkIZhoQ
	FIdZis7mlBaWxWxv6KVLzm+FN/FZEFe4bhZo+kxs+hSUupR+2RJvNeIGSDAWOBcSnVNAQe8z3Sx
	1hRwnS6f0AT0/XWZaE2LkgL96iVxuBcA=
X-Gm-Gg: AZFdTZdvJTVFSXro3AICbFnIeLn29bSENqzMqxOCuPbq4gVGAzTbVOiz5Epe4U21pIr
	C+34FDGy3Da0BwJQ/JcuizabEpXcz2iHmVVoRxQ7yC1i0h0F0IJu3xi+rT4BwvPVnQr11oEQzxz
	RdnRsU2es0HJajeFtSZPmjMXczQ2dM0oDNKtUbJ+yZ07lxVfCK9tn/WkAP+OqTV2QfirEzE4eaR
	YDqte0jJBEPARe5wEl/HjjhYG42EWOfZ4sVVbbrVR/um90da6JZXkvpPCRWXXnEhBsv1848X39t
	QMxqT2dO0V1BxXTdAOjKoWh1dHxCQtlqCn4LgtvByOqyUQX4amyuPmJku7XxBsdL44qth+Il5X7
	dT9svrsRZNRBGeKunYPB0CYos90M39GquKUa2Q4dGSXrQionPW5zQot78ar3XJoxQSv5RACT+YK
	vHVkdb
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id
 a640c23a62f3a-c59ea7c064dmr2213081066b.8.1798878236732; Sat, 02 Jan 2027
 00:23:56 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223072109.3464636-1-oscarou@synology.com>
In-Reply-To: <20261223072109.3464636-1-oscarou@synology.com>
From: Lionel Cons <lionelcons1972@gmail.com>
Date: Sat, 2 Jan 2027 09:23:00 +0100
X-Gm-Features: Aa3M54pwEFFUFDayAcya0ii5TCz6AOe5W13kO68c9ifxr3C71W6VxjT9Mmeq5TI
Message-ID: <CAPJSo4UbucGaL-NcTNwMy5tEF=iQ5Boj3LdPnedq7Zmwp+1rSg@mail.gmail.com>
Subject: Re: [PATCH 1/3] server41tests: add SEEK tests
To: oscarou <oscarou@synology.com>, linux-nfs@vger.kernel.org
Cc: calum.mackay@cdmnet.org, jlayton@kernel.org, cel@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 08:22, oscarou <oscarou@synology.com> wrote:
>
> From: Oscar Ou <oscarou@synology.com>
>
> Add tests for the NFSv4.2 SEEK operation (RFC 7862 section 15.11):
>
> SEEK1  SEEK for data from the start of a hole returns the start of the
>        data that follows it
> SEEK2  SEEK for a hole from the start of data returns the start of the
>        hole that follows it
> SEEK3  SEEK for a hole in a file without holes returns the virtual hole
>        at EOF, with eof set
> SEEK4  SEEK from beyond EOF fails with NFS4ERR_NXIO
> SEEK5  SEEK on a directory fails with NFS4ERR_ISDIR
>
> SEEK1 and SEEK2 report unsupported if the file system does not report
> holes.
>
> SEEK4 expects NFS4ERR_NXIO, which section 15.11.3 requires for an
> offset beyond EOF, although the section 11.2 table does not list it
> for SEEK.

Could you please also provide support for NFSv4.2 op READ_PLUS?

Lionel
