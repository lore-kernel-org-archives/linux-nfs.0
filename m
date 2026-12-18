Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615844;
	b=2zR/L2metfBoXFgOx7coKTqhtU4JlFyVvnQqaL8e1s5WX7wHQsNbws9UIOSyo+T3fzDr
	 aoY8yFhZnqf5pmN+XhFvIPh0OnqlYjZ31cUWPrwIi4ZFo66XAqVItEymlcWwDyRfGuv5f
	 p6Sw9rwKHC1An0vV5nqti1kNvH7v1h9DC/sZS8ntpc06Qj4H+YwR4oTh0moayzwdr46FH
	 HxxV1adCplVPtxHK/yZpyEgJtLV0BuP9PQ1mTsuCmpnnncj591opWzC7uLz8bXoT2T/sR
	 qchMGEFT96mb4dba055qZ/AmTVAyBQol8Foi8RGwMXxfol5KEtILjrTykdYIdQyxMSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rRf9tFqrRnYecJGuf9n6eUr9VcjcQIvHq/ELF5zx/ks=;
	b=uT3VZTSaYyJ1SJnXXqv8xzqHwpeOujc6HwfXh4LIT80Lx7imAwWu0W47i4qQU4qO9yAq
	 gjP5lIGPNmpUpaC061o7GWp+j6hzYSK+omn8oqRi46Fir51rjUVCv/HXw4uLgHGiH5GcS
	 X2f5khIVn3WreJUwVrNhoo/V3zoYh3AAnX20GwklOR7lEaGuZNRBE2jAlXW1Wk+dpDYCs
	 yVxS3caN89e+hlmFq2Sr8q+B43ru/XpigEoBEwjHGksQzsinLkrR6xGdaUF6cAfE8dUd4
	 Z+yULaMEsejiqHeNunB0G5HNY8Nqp3csYo6LW2RXv61nyvOqN5g4LPLjdYE9TLvFKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=L45mvzyw;
	arc=none smtp.remote-ip=209.85.217.97
Received: from mail-vs1-f97.google.com (mail-vs1-f97.google.com [209.85.217.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD014606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 17:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD014606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=L45mvzyw
Received: by mail-vs1-f97.google.com with SMTP id ada2fe7eead31-7db06eacdd2so703579137.2
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 09:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797615842; x=1798220642; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRf9tFqrRnYecJGuf9n6eUr9VcjcQIvHq/ELF5zx/ks=;
        b=L45mvzyw6TMRbf9C8+Kpcrwxh7WE6NUGXiT2hCoTB7bpsLOUoQts9BDFUPsVhifzS2
         PIbY0G12UlEEfBGEu05lYNbrPuBMBEiQiDQuISkq+N5zvmKOg5NLwbMsQNHQyh+BG8gF
         UYFiUidfF2sTDt+UO355PzHYf/hcXsRgJLRWoVnD5OF7Hb0IoKm+GJoUA7zwQaZjNxgC
         SBncsmMLrWeK/bwU/yTwA09ybeWdch8TMBprW7xRZNnWlWpbPP4o6NcOdsF2iUuovICd
         Ly4dzEE2/+6/ZB/hpp5X5VP1q2IuEb3EJ3WlBTLIlVVzYFUFm46KMuSInZA09Dx30/9q
         3oxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615842; x=1798220642;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rRf9tFqrRnYecJGuf9n6eUr9VcjcQIvHq/ELF5zx/ks=;
        b=2aItccBQht5xk6TRp/tvUI5q8lbrpro+u/5mSr5krEV+IyfMFmCrWt9fEgw7Pej7gg
         l5piSbWzLEMRsE+2oV/8NIdoh1/uzbPLEmi0O9rFt8xevwURs/ClMT/Qc9XdDF4oVKVA
         7GKuIjVUbtNnNbYoQwfZmjysC8Cx7x4cen9NQdduuMcDkUFeE1v7OEOvRqHmXq5RIeGA
         JwIDV/sgFHteslN347/MW3vCn4yk9RMfCVDbN1uHIDrJ8QW7h4uggj58mdewiXd4BaQQ
         93f1emegigV6JQoy5px2x+tSfi7omyxRQR6E8gUU4crzD9qTdR0Dd23iWI2JGY0dAOi+
         xvlw==
X-Forwarded-Encrypted: i=1; AL+hErFe1TztK3p1qoFcCEXAncNUsvTTVDa8dobhq6HlgqkA5AZHr79PhlpNqTPFx82SiGawb5DjuY9dVd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9e9ZEV7G3dPkq1ZQbYSr9hh0h0h94lcgkrcXIJsqWIBrh52Mg
	c3LPXdkg7yKVikYKcX787/EOSv6YuuXC0a5+5bJZ5Bl9FfjVSRTAuKUIowYp35/vK6EGSBqqK7z
	e1uIqrdOE0E3JGKTVkWPVFNrsPpOFfWNxG6S3
X-Gm-Gg: AZFdTZeH0hUVj+74JPq4SaCnhifkQ4+HvZM/reuX9FVgCCFXUyDQcQWchcM4jRe2mi5
	WxjaPglMdLqSLaEIeHPu/jCqibQfb4NkFr0p1N9pZ2/F8AHDJab4Wyrpb2G7YxEmJkkcDBryCrC
	hMt8c2GK/1TMleynKrwkVc4xXQk9TVDgOptUYsDa7cc+s7mfMtI+a7CXCaP293ZVWLk5ri7fZB3
	64QRJi0bCLmAgD3XBPRTma2EEKh9Wa/5/X9kmWny4mI64Ijx6r0vBckvBs9Vcpfw7WCk4SRbTaa
	XXNruL7uHHT2wz5M5dgpGaq5UDkQWSp/T+/iXYd6PflloMvzydlz+Kgvs12Tk7DFCAel0h0vmKf
	eRdvEBgaIIgJzwsw7TF2dYD/4UEgzvtsTvJA2W6bsM6qFr2/4AQ==
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd76d045d4mr1841811137.29.1797615842569;
        Fri, 18 Dec 2026 09:44:02 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dbc059f2b3sm270248137.28.2026.12.18.09.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:44:02 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 97E143401F2;
	Fri, 18 Dec 2026 09:44:01 -0800 (PST)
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
Subject: Re: [PATCH v3 02/26] NFS: add tracepoints for write congestion
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261218-nfs-write-congestion-v3-2-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
 <20261218-nfs-write-congestion-v3-2-1da701b0b38a@kernel.org>
Date: Fri, 18 Dec 2026 17:43:58 +0000
Message-Id: <179761583894.1466430.2439804423567039637.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615841; l=1809;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=6b83vnqX28orsx4AX2uKVWnixsA+gWzZedCWMhnkb2s=;
 b=EkUOMf8De3BTkxjDIXND0en8kULKF2zgxjw30HkkjTz115MFMarlp6Jc6P8cr9+yVKb53PnP/
 BPd59wNHxipCQp4W1GEbK8EN5ymnY+0R7l9edZL7OpOibicxKP2oKgC
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> The NFS client throttles buffered writeback once too much data is
> under writeback to a server, but nothing reports when that happens.
> That makes it hard to tell whether the throttle is doing anything, or
> to compare its behaviour across changes.
> 
> Add four tracepoints:
> 
> - nfs_write_congestion_on: the in-flight count rose above the ON
>   threshold and the congested flag was set
> - nfs_write_congestion_off: the count fell below the OFF threshold and
>   the flag was cleared
> - nfs_write_congestion_wait: a writer found the server congested and
>   waits for the flag to clear. If it has cleared in the meantime, the
>   writer doesn't sleep, so this counts waits started, not sleeps.
> - nfs_write_congestion_wait_done: the wait has ended. It reports how
>   long the writer waited, in microseconds, and the error if a fatal
>   signal ended the wait. With it, a trace shows whether the latency of
>   write(), close() or fsync() comes from this throttle or from the RPC
>   queue.

I used these to check the eager-write fix in 06/26:

  - on/off pair up (480/480 in a 4 s, 16 x 4 GiB sequential run)
    and report the DS as the target.
  - wait/wait_done pair 1:1 (7462/7462), all error=0, and the
    elapsed time made it easy to see what the throttle costs a
    writer: p50 ~4 ms, p99 ~14 ms, max ~86 ms.
  - On a write=eager mount every wait comes from the writer itself
    with sync_mode=ALL, which is how I confirmed the fix.
  - skip with reason=INTEGRITY fires for small fsync()ed files whose
    last WRITE goes to a congested client (617 of them alongside a
    large eager writer). That's the case that couldn't be seen
    before.

Tested-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
