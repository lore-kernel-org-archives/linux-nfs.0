Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058305;
	b=ulOxN5/V3MWgzc5BqF/9fm6hChoFi8J1MuQmZJO4shUBtot4fBTiwG+xUbl5Qf8eNUCi
	 vAiee3C9lYeNJtLKMDXtC8B46M15XHULX0cPAX7rQDi4FpysQPDCNiTR+ZwBIuRcztrp+
	 e8A8d2sqlJSPBRzKmfbtcnyriUF4qXOgidvLijUr4FoIXwBlBsjGdN5qBOOJimGI8Ggbm
	 HZuUgw9XYOzcMfTKEIGmxrJMculvLAkXYnnLoCKooK3da3OUAPO0/ypvFam1SSCBQ5GD6
	 2aLfuITU0wRURi73Lok9h0haQphHpxdMt+ev3yIoFPeHbu2UoRj8GJ2BLVDSdsG2baw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Pl1mA8OXNqcutXDVoWSXuyDff0QmU1u4FuGXnl3gs1Q=;
	b=omTa+sjNgclFvDe3nhYVwjYE0x0WIKWcAaSrAFutd1kY2+74bhlCeXU0mMJHkmuxTpx4
	 K8jy0d2yrbkoZnLxrxoukEAAUJEEoaADmeUPv1wUGK2gnbXx0ze27pr8GraT0rFygkvRJ
	 N16ivYNCLDTJBUU5lKmGJkX/wnwSTWWCqQ37SRYL7iD8Jkvacc3XwaIONRYPBeq5cmuor
	 6sGckPwnp5eXpKJOr73MbS+cmAoXr/i3l3HMw3csooAoVeVcgCieAW2AWfSKd/c1Xq5vg
	 3E3bnBj8JLZ9Pax3dnXzaNbnKEG+KFdiWumlei/DRBppnn0FvnBcSwvvU7oOxJPdeZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="SsC4/GBG";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A43606A31A
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 20:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=SsC4/GBG
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2783496a12.2
        for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 12:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798058302; x=1798663102; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pl1mA8OXNqcutXDVoWSXuyDff0QmU1u4FuGXnl3gs1Q=;
        b=SsC4/GBG4VS8Fu5yUzMrQtUTcNXT8DuNzySll4YOa//H90DTGLBu0D8psbUlgtpJnD
         cXaiQ2pCR4P0oEiNuxfv2dUIJpmyApph/0z0RJxKHWAW5FfMi/z+y+VwioY+EYkTiFPq
         cYsp9rCJOJJnXMWpHArdeU9HuH71tWal0JZ58=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058302; x=1798663102;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pl1mA8OXNqcutXDVoWSXuyDff0QmU1u4FuGXnl3gs1Q=;
        b=El7VqtVCJW6iE3qZK/NUqUb8sIs8hcbZovaGfCVbNzrTh1ncbnoMIw0DLlrrXJZ+Q6
         bMkeaYVa/ae6/4ubCm60+QaTCEI7/CMaioXZG+mGHHwWmoSupWjscpBT6f6ZFhXOFUiB
         TmF8/uSIfz0wyOKdkRUIpd66luLgGEr4LCzotCUhWH5Q0Yhd22O80hc6lcN/7MCSYWO0
         KSvVvJ0HLelarBh50iilfF/wcUe5SsjJbntyzC4MuiO1SZ3arAxQfi5UeWzLGKJF9tFT
         mULld4/dx5P/QYMFZwugh8wKpBThU40hP16seLvuN27IM+nki1oFg0vlkW5AjO138Drn
         lRKg==
X-Gm-Message-State: AB4q+uEWpxU+MgeSVZ3arRhohhNMzFpeMbftjRdSI2Jt3CBrpN4W0okY
	i9yGq+O9hB0bXtaQWWrix64koba8/YibavMkM34WDMvctGYlospqi4dV90H6ev6rfVWBcDXxiH7
	+KYC4k+4=
X-Gm-Gg: AZFdTZcQjACn9QwK9n9+RGmac3Q/MZXky3lot/XjJTNJBXmnGF297JODS8hNaI1K6DF
	68WKntJxS+qBHfjLpIgaI5OX1OzuDlv0lka+3Tq3P5JDjlrwinWjLjROJefscXue3S441DIXkgW
	38ug1yYnb/+FlTE5nZ61R0K+NuKu+LToq54S0nJzMVFhi8wcj9Z/20Ba4MHQXvA23oUHwzDuYS3
	2Y1QnY9aWcE1+Y6cXRvN9z9DTo1Uw/jZHJQ8upMbAiFGqMGvyPugoD5NB0aDT2RXXafwcGzeteb
	047lB70DFP84DN0u63S9bJbfDXtN74PeLNkGHSSN0lh1KKy13GpTeM+JjZ2MFCPl0ePE0kwjgOp
	az5p9vIjyNtNBmwd5iFQy8ZwIr2uwZkpsfW+lH+nHAj6fdtwm7EZzCAHI70M36l0A5r7c4OKcqS
	seEzRuZrRASr8WA3ffCoezAIlBtKjX4BLOXqGHNksXGR7dzx3G1khrK/MZz8FPBtOEi0iQiRxma
	pXTsh2MLWlePZ8XhK7Mq7E1UmZ/wq5AX6LQ0gMK1XDQSAhTJqLTK+HMXvfRisMRhhyi8ezqowfm
	2zK+wM8AsHHb8cz4JGTQSE2S+6Eg8iAMovNBojIYZNTFBU5Y4zzHoMh18Z+xMHXjYq25bFCYvcw
	PxZKBVH6GM44pGw/ByZIjKnIQ8oUAXdrblDoUbJu4SV1rRw==
X-Received: by 2002:a05:6402:1d48:b0:6d4:5887:36c6 with SMTP id 4fb4d7f45d1cf-6d4588757d8mr2100640a12.19.1798058302453;
        Wed, 23 Dec 2026 12:38:22 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm3027791a12.25.2026.12.23.12.38.21
        for <linux-nfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 12:38:22 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso1750649a12.1
        for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 12:38:21 -0800 (PST)
X-Received: by 2002:a05:6402:5110:b0:6d2:980:e661 with SMTP id
 4fb4d7f45d1cf-6d2fcc614fdmr4377278a12.6.1798058301725; Wed, 23 Dec 2026
 12:38:21 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
In-Reply-To: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 12:38:05 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
X-Gm-Features: Aa3M54pISFxPzfXGGx_dPO2wnuHtCHBmR-ycOvlXvQLiYp01q8AfhnUrrmjbg5c
Message-ID: <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Tim Menninger <tmenninger@everpuredata.com>
Cc: Linux NFS mailing list <linux-nfs@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 12:32, Trond Myklebust <trondmy@kernel.org> wrote:
>
> Chuck Lever (16):
>       SUNRPC: Split recv_lock out of xprt->queue_lock

So because I don't have cool projects like Horse Tinder, I have to run
my AI helper on just the kernel pull requests I do instead.

It's not glamorous, but hey, we can't all try to improve the lives of
the single horses out there.

And my trusty little helper noticed something I never would have: this
commit appears to have a semantic conflict with 9d84719d34cb, where
xprt_mark_matching_reqs_disconnect_on_release() still walks recv_queue
with the queue_lock, not the recv_lock.

Anyway, my merge now does the receive queue walk part under recv_lock instead.

Somebody in NFS-land should really check this all. The fix looks
pretty obvious - that thing walks two different queues, and it just
needs to walk them with different locks.

But sometimes the next word after "obvious" ends up being "garbage".
So I'm just notifying any actual competent people about my merge-time
change.

[ Side note: I don't love how the xmit_queue is protected by
"queue_lock", but recv_queue is protected by "recv_lock". Would it
perhaps make sense to rename 'queue_lock' to 'xmit_lock'? ]

All of this is very much "Monkey see, monkey do", but it looked like a
real bug with an obvious fix.

If it's wrong, please edumacate me with small words.

                  Linus
