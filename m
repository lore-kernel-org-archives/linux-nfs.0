Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671834;
	b=eernAH5Zf6zV/EpRBgv3jftdZVPiN9leBthmy4Y7pfBigJfJjjW6uzYruCmkFrmu5yMb
	 0pcKJtENjfXeVdOHugmoBKCPB1yWEkseyCa5QHKiAwDD/Iegh8hBbghK/o35iBFrYc4Lk
	 BUQxYq8ZfsLhKXGUAn+jUeYygCBsmXfs/tmUJo/WSDM5C8CcAIVYBBcvcMKqMLwusgqlQ
	 BL6oAUVFQhg8rojTKth2+A3VgMJ3ZVqJD4CtZUkr+g9a148qzWKm2V/5G7J7dEGoiE3Qz
	 cL6JpbEhI8QMz4I+bHQ43eIyhE+CNyrttoCbow5JIQvs+6DgTYx4Xq6DmCgFuedEEEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
	b=hMZWD4XvKQLRRmcDGsDMX0VdxcUDi7fIt3EFNCWS4Pvxx6KXZUQfotPg4sNtQPXrksCf
	 7tSAVVzhqKx9m1WphagoqVnjANWiFfzMe9xBfZ5RfnTF4eKZzT52CcTvwf1sxPR6bIkWN
	 bB4moaULfdAgt1sROZBw8igWkVWMqZIwoUPz68eLEATpjVR7KAMNMa7vYSyEf9SmalNGz
	 rogrobMcMPdaR8xZSHi17ExiQu2q7NzOYqPZy8jO/+FqD/qYWeJM/CM/JlQ5tCnxiEgMz
	 tIojZSbgfBUq13zXcu/h+l/MYpQtF2aFlfGKHQd56AnR5ELcC00wYxo9nwY7KknWb5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E60606A333
	for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 09:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E60606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-681e15ad12fso6195d50.0
        for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 01:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671833; cv=none;
        d=google.com; s=arc-20260327;
        b=F4SIAaalZtPJyBOgD/yX40zmWlNkgcyQWWk2JwC1U7YqB4TEYKY+35VwKsCAna7spy
         t/WwqpkBqHi70xYM1EiJ8APBieI4I5dFut7tOu/rgrJsuAstA7zWJ9M02PBiSw1VyPJK
         O1Vrc6Dg1CiL4Qin/ZXGaFt7a24oj+3AibLw9P+r+Hj5/hXxlz2M8iwyQcKGiNj4rjaY
         dUf2uPKMAq9rIc3hPd3EqJRsE8SqvbRS1JF3ElEc10Nqaeo8oYCOPPtEfj6rCdMpdXXX
         abTAlMyb5Ujea1XYrTKOlaQFvd1J7hNXE5U2uW4lil81i188WUq7sSM2hewaBY35Oybx
         yHVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        fh=AdS4AW8FIMlYf0qtXyq2uLafah5lj935oJVhLDywSiw=;
        b=qbzID83gfsDCa6ed+zILMcOctmhItnroulp/qGLqThrPFSfPF8Ca5XuGg+cBni6bCx
         S1YufdL6pflUgdjVAGKLDQKpdt+YjmB5La9lpwEBTHkVHWYxU4VMzWGoBDAuFlZy01EN
         iNwTnbQaJuhlsz2aLngq7QsZFhtKgOppAO1kv9Lj+cJG7+pzdjh8DSUMnjbiiw2Wz+bi
         QPHUXavMsLSuu6DRc9x+rhVBMv6Jp+qnd5qOJ+bHGJXnAGvVWHJ2Afpz87JSp8W4X/hh
         PgBPbXrphSni+OZQZtaQrtrXF8sBfRUAwGHJlddDR9OrmV5XBIfogvYA9XWcKSA/jhJg
         r20Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671833; x=1798276633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=aKJVcbqP7NUNe1UMb/lnDtZ+wm5t595gWWd5fi1HosN9vQC7oAe3suLinGxxGdOpVU
         2NYPdidexh4jEO7XeBnwA+qPUXdIekVVKxdKscHqba2oWlt2a/YsAf1o4Ujw2aOWGUYZ
         dgck+Ht3zndjtZPwv10dwhPI/YZSBbcxu2yJEMAMthLq7xlwV1KPb0rRgNOLwYxzCfbX
         zCOT2fL4WBzv0P6vc4HGZkfiCDBp0dUrL1UW2RKS8ZzZwMp+GpmSv50iqkJTOs+WOuI1
         JbzohK/MDoSBQCUtFXB9BnQjOklAbVGLLZQHJh+xGhHoetraZVWuBEIZSealu1hbeGuV
         kjdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671833; x=1798276633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=0wOZwrhl+kMg2PqZUSum/ihJ7J9xpXSo3u0b02EMoeGp8qwFcO6yVda0VzsvXLoCgr
         YwyFK1t7VAA6uDNIWz0e3k4GEFZqsld3XNIOcQqBVkehoYCU+S2ZXoweWvjsip/6c5pA
         XGoy/A5pn69oXXlhRJG+gPDHpobQUnbAfZNGQdqSIweVMGSs0jCDSatRQvMc4Ucs/jTu
         meBuh8xV9StnB3H3xUmjvnFO2AMsF37H55csd8LmL5qcXtkSUTIOKf2MAKcL52Pq35S5
         ukt2WgU6FoaWGX7CMfNlBUSLpHto12FnSEqHk3Y/kpM6wMIXofosl2NDKmRsbYL52Q6J
         l89A==
X-Forwarded-Encrypted: i=1; AL+hErF0LCHFH0YyjgIBVCPHWuZwXkq30v0IbfCpsxqn6uuYXzk56fY7R4gkD3jdzErRE0dJSQ+qvVCIw4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWofoHwIyri8NOuSdRZ4y/xAowU61XJj0WcpDDKLzyR6NXPGXw
	/oVo4EXQEJuIThVyMH1SAz719zcYaLn51jl3HP4yUeVZ4+cIbPVMalHhFdqeVYsx5rL4H1jvTCz
	dZTFDzuWZ2czjSUXoDyuDMflQ8e653aA=
X-Gm-Gg: AZFdTZepXfsP41ukxG8OE72IQvXFySj/nW9XlxzbMbMQGRQi8XdtwmIBjib67GB5TNT
	3VsCiejHA9uJdIWW6XJBFBks+F0c72MNTEnNpbLL/gn7On7qnjl31ltJcgJ7DACy3xw3hchXF09
	BE9+ZDQgJyQHLBElUbXuf33ZU+PUnSFSshdcZYQEmP85HlEEJKMxaMtt6s6JXWZL3U1+BgtIPM/
	70QvVV6B3SZQBwgZ2mtUO5Jwpn3q969jjvHLE0/oHUDy8BL9TIrez22X1ZXg5xFEO/OEa9CV4ej
	OvvIFQTPP5xNqrJrJ45ZpGaeLEzgE1YOEwwqZWmW6MRa3p8UbYwwYAeb3hiEi+vumgbzowX7AeV
	6iLGeaRWlEBrph4VNjohyOnS6XD2VgooCTOhyQWTAmPn2Y8CgqKnJsr7OKqbh
X-Received: by 2002:a05:690c:e1c9:10b0:8b5:94b8:a17 with SMTP id
 00721157ae682-8b8e338d19amr3239297b3.37.1797671832926; Sat, 19 Dec 2026
 01:17:12 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
In-Reply-To: <179765608625.382735.7220328433113036104@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:59 +0800
X-Gm-Features: Aa3M54qoUBmiehQVWoWWWRwpyLvxRfCZa3aud1hTcXVxjv-SXlKNpOQ68TZHeZo
Message-ID: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
