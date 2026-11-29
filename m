Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943282;
	b=WZ8UW+Sm05k9dXvy4MCpCE5MxB+1BsJqpEXnNsAMwSPrV78garHQLjItCgn/W755jUau
	 gLqAnNGwGDPCtVlFkpdJ0iqPsHNYnKYC4AJCqvWwJe6CmoycDY5uz+G4KSilDhaUFdRvV
	 haj7FyEm9H/nODo5jOalQsTG2k7tVJaXFbpqyZ8Lp6i+J8ZSK7upDbvETRbxnIFDSSUl/
	 klqcq7QOn0dM9sIBa/B6RMaD9bKdbFX5Y+fDX73wNkVG7gkeIsgXAzCDXO81Lv439h4GY
	 jEL/FeVWl3vLNkS5k5836L9wIustJBi/tpsz0zzecFVr2RXrXHgqWu16Tsi9OlHG7pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Jw2uQaeUbnqidvRUvIlVSBvz5vmwFllGjYX3mk4IkBs=;
	b=bOLaRxt4sCFzTxld8tPe6z714vQDPQjhyLZTHT6p3i3nBN+4Kq/4RPrHI2f3GiUGkyT4
	 ExXgDu7u1/isvANRCWzGTeHUc76H8P3DWRpUpAQbEPzBiSYeEC1Pzdm/Qzs9QXeJ+FL+T
	 n1PTMGC8MQGH/r1ZkasSIXzKG0Y4beKEqF6cYAJqFzsiMmuWL1pVFzuTkfxFTBfz+FFmi
	 3C3eEDL/EzoUzgTM3leJA3TBaJIUBn1h/tLKuVu9s5ihRMaKbzQC+I5LlpBHgAtOyNyCw
	 eXhfSvbMjgy7IEH7n8tYOdOqT/0EWOwjesgqVhsVYmZIo7ozK6WNDG9GeX06lT0CNJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vastdata.com;
	spf=pass smtp.mailfrom=vastdata.com;
	dkim=pass header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b=W1dIWmo0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5D7606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 09:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5D7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vastdata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vastdata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b=W1dIWmo0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso90255955e9.3
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 01:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=vastdata.com; s=google; t=1795943280; x=1796548080; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jw2uQaeUbnqidvRUvIlVSBvz5vmwFllGjYX3mk4IkBs=;
        b=W1dIWmo0+Ybc6WbSWLHkJrvCOG8u+l4FKELtNN7wozvsxb6+DJn1gXwcY0JRL6n+vd
         WoLR+UZ0SbRtGreof5eNa/8pJchogBHIzWQDRs1Wy+MMLY4OiyDhOqJP/dL1WJREmHrr
         OjthmJpRFFTyGmTseT9trMXm6TiSGw7rB1DKFW3cUgDVoJutoGYC8yek5OloNQQR+8ZK
         ukzUjaJZ/JoJkWKoU2LfeoEbZ/tDjTA/TKFgpEHV4x7P9D1knASeYeBgGLEov+2K0v4G
         YOhuTe7MJ0cIHcqdBgK5GDgXI++XQMNNaljlods+pG7GAKgb0JhNFf/c1Nxp78xUKK1a
         qYVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943280; x=1796548080;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jw2uQaeUbnqidvRUvIlVSBvz5vmwFllGjYX3mk4IkBs=;
        b=asP2Y6XixpgRPNJwq9IcFgdb5lccEFSf2XKiZKxsXMUcbrL/NqK8lfol9vlsiNTvW6
         pdsck4ZGspPBVn7AQT13NHt2fWMEwoienuq63xdYOklg/70r1hDediekdwRwMhq04TaC
         VqynDTDzak7DOhmNnbYT/ZmINpoeoMamwArr3IpgjCLQW7qMgPy/QIMnEOj9qWNrylP8
         t38oHYrAxNZ8P+3RBi1jtCNh5sMNAFWbeo2KjLaUbfwUjYPTjx2lF/TPdX6v/UcOAF8p
         W1H39Ph+Pi0KNPtSnPvffahNaLkQkDQCFaQJTKCHjnyCttqXb0jfWb/pTiWK8QyDorBz
         R2wA==
X-Gm-Message-State: APuU4Z/CEQ7adhn/MDK63n3k3H/sCVwzGI679IbT4wUN7j8MQiEZUK94
	imY300ex0IbSU2MYmYTPOySQZfuNPRTRAZheY/89/QtEc3atnB6/NhAcpCDxozLE/kc=
X-Gm-Gg: AZFdTZfRBdlvAhCu2O0PVxrFVK4XDrzCH00yZk6grNRmTzGC8O0l82njP1S0HHiECY9
	6dWycdw4d5lmrNn58qidVGtDk3NKllFrxBLG5I30+dwHe1kAzfa+BQaqopW8gIN6um6y1r4oq6x
	73Z5NTFw1pJBo/HtphxTKILg24RF+bN6bPAI6X6eQlCzo/JqJ72z/kIxctY8NMCNY9Iw9BmvuuC
	aRDk00IWYxci6hcSjaJr6OZ/Jwz2wNlBzl7PzYJgVIl5BsWGmXnFP+BnORn3qY2JyCblYGlR2L+
	O6pgZ8TwE5zW3VHOpVssHa3Y0kq56gYoKnGwQ7QQl5mlbemPDCEhhwTxEFnvPpMtDY35ULBv568
	WifQrxFROpLKFv8lX8AgyfuZ4nCaISnA0kcX8bNNG7bJ0eBeiiAJCZRWmRzYGKMeTUhCkh5qVwl
	fg+GocIkYLoJyOBCX0BP7Q7kY1/hHkGYSUgBNmUeXjOQ459RSaurdemvIvbMUzvABeqKu7bHAWs
	S4zghhOCFNH6oZPtyaqNkb7/IS6fUePUbpzvQSUBFBqgPab/8seYx0HQwv3B7Z0Bzt6esFTAY98
	hAbNkGUoJO+EeUNGUeDW1gg19C2FQZUwx6WDsyPPyAtyKIWafM42PRAWM5zP
X-Received: by 2002:a05:600c:3547:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bb88809795mr614141255e9.16.1795943280404;
        Sun, 29 Nov 2026 01:08:00 -0800 (PST)
Received: from gmail.com ([192.116.95.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm55068068f8f.47.2026.11.29.01.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:07:59 -0800 (PST)
Date: Sun, 29 Nov 2026 11:07:56 +0200
From: Dan Aloni <dan.aloni@vastdata.com>
To: smayhew@redhat.com
Cc: linux-nfs@vger.kernel.org, 
	Hubert Dziedziczak <hubert.dziedziczak@nmc2.ai>
Subject: Re: [PATCH v2] gssd: check the machine ccache's TGT instead of a
 cached endtime
Message-ID: <gep6cknlmgiqgoe3zifzn5cnw5sh4sh2caolaykivk4b7tq2jf@jv5pddpeqsme>
References: <20261129090414.2057668-1-dan.aloni@vastdata.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129090414.2057668-1-dan.aloni@vastdata.com>

First send has included `tools/nfs-fh-verify/nfs-fh-verify` which is a
built binary that was added in commit `c1f521c4f7e198c`. Better remove
that in a separate commit and add to `.gitignore`.

On 2026-11-29 11:04:14, Dan Aloni wrote:
> gssd_get_single_krb5_cred() skips the keytab kinit while ple->endtime,
[..]


-- 
Dan Aloni
