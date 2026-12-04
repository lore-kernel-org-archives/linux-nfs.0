Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391081;
	b=j9+cv7WfqZqx2HAVFPkQoEr20JmwZQyS96fIknpBO0S7XIiVnL0iMbVu1fUvtytzudQm
	 zFcrij1GezDKLlQiNyg931RLq0YJGRpnHMSqEdxvXNz6xEVDNaj0+JRntQSNeUwe++O6n
	 hHswD+jzn3twJaVZrFhLTlbZO8K7PJHjWTkoz7c0eEwvKB0QjwGS2eH9U+xx5kHZUANsu
	 GJkH0hSZ/sCGBmejbMNcQNV1A80oYgL6WcqIhTEtqueJxkxHfiEnHreFnKou5xbDwOIpu
	 MM3/Tmc859h0TpJb4q9sPYRpCff/RU9JucLB5T2JZnhrWalbLdoI02Mnt9Gk+4crqcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iNkbBMEFSsh1PXJenUzS9LaQMdKLxOkCBMjepXdo9OQ=;
	b=0ZzZCHvdhSnHAciUAvmxdp6rOD/9YKm965zbW3HwV2HDKFBf/cKGELDmBt0u+ehCvmyJ
	 mXkh86LMqM9TB5U2v1YFXYwC8Ten7vFFD38ZKNRwq4uibdr3qfP0nMh0Yl8TvrRwAcjmu
	 kQD4nZq7pjvLz3RUPrh09i23SnFQyOetUyswvknp7YqnDUSvleQIAwjs9Z1ctt9JKbC5L
	 iXA1OVtiahAd55x+A79BpFEyWMxtZ6ROqNB1mlY0KRpstj8416zGw7dEpGthlnr6CFtQD
	 /ZT3dr8LK6ukGaa4Www7W0/cftsicsYMlgoAoZN4KI8AOGfHMqrhBbhwDiYt8456vBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csyWZIbU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6654E606A322
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 13:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6654E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csyWZIbU
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f12565so747493c88.1
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 05:31:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796391080; cv=none;
        d=google.com; s=arc-20260327;
        b=ipl0f6j4fd/YXy1SqkSnUryus3h9LEF9XvIbtv4e43ECx+pIVbVnZkGJj8cs9WKBNF
         z0Fp8XDLv8aag+PCOOEoWag2sSMstY9Lcs1xyQ/FqCvdZTNRK8RdrNHiYHt/qmKBIIfY
         NrWwbBy8BKRlgWq/bVlmtXJG5q61yjU45WG+6GKkrlWCcaIiou4lOlM00cCLdSZLA8o8
         G/fa242CcEm2+vkovDXkXQdCD63VFtgzDBQitUW1edCgMt6uSYwSVAWXHi5s07cP1oRk
         /hVuiuAxc4zG6PBRvBa3EsBdcH7Wt6ELRmKW//fcsxyK6YdsulfGlgmHkMgZnOwb5JnA
         HjZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iNkbBMEFSsh1PXJenUzS9LaQMdKLxOkCBMjepXdo9OQ=;
        fh=j2cPGb3Rx7Eub6N/yTtlbywJ947MkRljCAB3NWTxRSs=;
        b=ZwfLTz3BXc98PG4VEEkp2bui8QPALos8gqWdEvokYsz+M02h7sWCLDMzfXIpAMvY36
         KQ/PHzjSYGAMMx14tBALA748WDt3yVDzTMmUqg6g8cBZrUOhLX7CNr1ix2Qb8agH3KHy
         AoMvf8qpQfv3gfbr1mSkAPTScOx/SruikWI1cU94okxmCYlOwbqMS+36kDsCAYU12REC
         a59G9tUR7YuyNVHM2TsPohp451+D+iG1OFPABuYot2TzCMmPMU+MG236Zamu+vNP0N7z
         EtQG1mKV6CM5jysw1N88ZrGrovS7r/nJKSPTz3s69ZZBYtEXwTmtqSDRP4Y0cCzkZwNX
         Wu6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391080; x=1796995880; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iNkbBMEFSsh1PXJenUzS9LaQMdKLxOkCBMjepXdo9OQ=;
        b=csyWZIbU8TYm9YW3uexqaJHtD/N/1RrSOuSzfvH1KvLIiVYvE673hk7WEBGH6K894c
         qTaSFU6X0LpUP/UKanqxGf9YJIrRqA0ZdClbScbL5pS2utj9U2oQ2HnU0sz30HmHr/LS
         GjkJ1+hNnedG1aX+EVq/XWWYeZiT2TtNa4+S533piAfkYp44/5YNmiO+M4KlFZxrRU4j
         B223suxCX1AnKiDk2OrN0gT6DDfK5L0d7Bd+bNg/qr4hexq6ZINz+xTquI13yQS6sh5x
         /S3LSUDvePjyZyJWgKGl/1km2WGnOE5j57lyfzhzWjyNLTmFVgRNtsQPMdweT5roZ3Of
         UJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391080; x=1796995880;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iNkbBMEFSsh1PXJenUzS9LaQMdKLxOkCBMjepXdo9OQ=;
        b=LDhlWiWUFz8eFdjF6n/jkRmdDFX6efBAnGzq6AtkZpejRiif07+VOq9wQ03JxT+za4
         NcAW7l5gpdoeHBTMv0mfL6wmprBTb8vr+X7YbPTpbMqDwRycdf1gu5YxcOuolIOe8NPW
         43S5dtn6bALSfFtw9tSHgEogk2evJs/WkhNRqNh1CVMhUoDv7foDMf5n6o14Hgz8FK/s
         lHw7zEp9SYf9TXAxDXYVkCkP2SoSURpVs5akcWnm5x2YB+DjnGKUXr2Nu6jH5J6JcBEc
         7+P0rBY9zTTXo+cJC7K1U3cktr09F7a3JcXR4QP7N1Elz1z7ZzrEv2/2CBVgROQOPuQQ
         X3Mw==
X-Forwarded-Encrypted: i=1; AL+hErF/SfqZzyU5pk6sq4OJAwskQAp+4kzNKUJk8TjiRLIudsXX5k9XWBj2p/Z8jbf4LtO43Jvqq8437eU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pk86llxKJVF7wNazDRaW3a+UrfwGN2G5+wgBS5k4rB3Nd3LKz
	5/oadUnvBkc+Vg+A5LCC9jSdNFrm/a6q5XmhxRN1mx9Hvp6ch3s96GDBzsugihXtIaTHNGKKNNL
	Nm20I939UkgTbzR1K6KBtjbqvXYdOzdY=
X-Gm-Gg: AZFdTZd5P7LXBwp+QkJZnRZK79Ui+nqFWWJDp77p7v7fmkC5XuCWb3Inc2uFnzctbRL
	bpw11+kfp0HWRm2RSVZqFph2ccj6VdgR3V/YR+hjAj9JE0O26EWw4b2WGtz9H/nR6o3f9SfJUwO
	6hAKT+xvK0Z6y1ovVRp7oAiUK46JGaS/cCxZOvU5wS9qTa+Zg8viJB7h8RsUUFPH6VHX2EzmjtU
	nSQzzQY9gy+OA+X+nL0kZhcMTYlgrTsMcvACmH6ZLOUzkofClNUAeEPTOIM3T5ImlmdW3vhJQio
	aD/Uhzuz3kagrjrpXEkDZcggOWc+QzF8ht3Os8Toz2ATDLGZXMK+lj1KdbXSbwBKnfa7TmdbLq8
	D3eoHyFTWjdUxEZeufahDfoc5cu4KphAoGQtybw==
X-Received: by 2002:a05:701b:4502:20b0:1b5:481:ff0f with SMTP id
 a92af1059eb24-1b5d725d196mr1923225c88.32.1796391080395; Fri, 04 Dec 2026
 05:31:20 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123092104.2518133-1-jade04342@gmail.com>
In-Reply-To: <20261123092104.2518133-1-jade04342@gmail.com>
From: =?UTF-8?B?7J6E7KSA7JiB?= <jade04342@gmail.com>
Date: Fri, 4 Dec 2026 22:31:08 +0900
X-Gm-Features: Aa3M54q8tM1xQ7M7Pe4U5Xlf-bNU4iPJgGZ8_SfBAavrFZnlgP2Lf8kUYgN-JKY
Message-ID: <CAF9JTQqQJaZ7wPfRNCrvOBs6fAUfHCkq0-Ji9+fyGgoRf8QzYA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/1] SUNRPC: complete verified GSS replies after
 context expiry
To: trondmy@kernel.org, anna@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, neil@brown.name, okorniev@redhat.com, 
	Dai.Ngo@oracle.com, tom@talpey.com, linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 23, 2026 at 6:22 PM Junyoung Im <jade04342@gmail.com> wrote:
>
> Hi,
>
> I'd like to request feedback on a client-side RPCSEC_GSS change that
> allows an outstanding RPC to complete using its original reply after
> the Kerberos security context has expired.

Gentle ping on this RFC. I'd especially appreciate a quick read on
whether the overall approach (completing an already-issued RPC with a
verified reply after context expiry) is acceptable before I refine it
further. Happy to split it into smaller patches if that helps review.

Thanks,
Junyoung Im
