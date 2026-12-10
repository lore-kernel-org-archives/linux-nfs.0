Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935641;
	b=cjtjR0IOwz3D4B5IHJY4uDIF184NZ4HzF92P2aBQu9l38gZ9/5hB+RLK73CUhusOH4IY
	 ghDsCBFvk9ErSF96KtMzUICMUo25RqdoWT9j+2zBlOlBb6BSDfSsiGUd/wZ7/oTvmc5GR
	 XlvrBhCYuNfPoPwmrnBoZE/uTHqynNNSMa++a30QhD8n84Bn7aMvpV+CY/tU8vHvQYqJC
	 4FAggWVgzBMVIpChqaEJYCsbg8bPpcAhjvkoUj6YB+Cny4/5oJsMhMW80YKKvF+JKiwXs
	 viJ7hJoe0fYx0DrBAFyOwXBzURavvzypgX4dQT4owJllsDv/rY10UQmdQEAI5XKn0cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qN0Ka6WyYCOfFNZGbQxqf7P7I7lpt4/9ujWD3Yww1v4=;
	b=YBfllDD6Yj/It4y3AjETo/+6TeZBFw9WbFu5QKFjqGVpi0H2mJMP1m6RzJqrUaLxnVib
	 ic+khiANUo+nvvBdZxPx8U0Mx4gvC1ttC/YPBj4UdFvl+fFVXONxXzmSNdvJ6dY58KUPD
	 egfQtaPWlloWR9kSm3RTrbO9QbGFus12+z8lPYEkyekz6BYENrq4zLpklXrXPzUtK8LS0
	 gCwCB4bZvA6MLnWnmg6+L9b2y86miN3AldgPS562ikWHrDafB2aLaUsahQrp2bcgqZSHx
	 m9hTBgQT6OsvKFj58dXPBF1GcoW8yeWCMZEHFmzr6Lmxqp6Db6bgZub3Oq1nFdaM87A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Z5UI6rIw;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF41A606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 20:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF41A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Z5UI6rIw
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce1897021easo264201a12.1
        for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 12:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796935640; x=1797540440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qN0Ka6WyYCOfFNZGbQxqf7P7I7lpt4/9ujWD3Yww1v4=;
        b=Z5UI6rIwJXmyD0rc8GueTOVdevQRdd7bGB0Lfx3zxdo4+YDbtIrcBc/9XjoFrvQ63t
         DmlQiAYXBufIQGe7lMb1ykLzr62Dg3qPiJfpOnZPWrW4Do0jx1EcNnKh3ljkdFOhn4P2
         fd+cdfPoXqUY+do4eqsajf9qPMYRnw/B0gCD8ePZE61bqsBeKMBohBX5sk9CB+GSN0ub
         r4CW0UXsQieLL4HqJVxpvPs6OQcuXDMyhkjK7vH4nbutdCFJQxxmYRQfMHwEYJtbUS/X
         GDzVNxUl8/+oq7fKQUEdm+WH6yXi1MygE9/4cAJb7uHrS6hjaRix4sXSztiUdEq7gQiz
         VfXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935640; x=1797540440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qN0Ka6WyYCOfFNZGbQxqf7P7I7lpt4/9ujWD3Yww1v4=;
        b=wxGSrzAkjZK3YDuaptFRfsYDsmW50j77p9YIDqhGgFmowPTlkZgElgEmKCe/2vsEd/
         +Jfci5IMekhjBxDUb+qzsiBPxBOYn/1ONZVk7qOXs00vpKxyQVIT0/FOpOkITXMbqwql
         FKUUN9k1fkX3w0/Ve+FHyUNWZUmrTmNOn8wBoHDCqVYWAmZhxhMWBw4IRue39JiZWEkk
         irNVuMPM9102iqQDD0XVEvHCRNDP7cr1y0+PmKoNEYcAL/xmwNAmol5J+PGgLGC//3rV
         9dklX+wbwTE1OV4+By549T6htPUDcalHXHPjnXtG5mkZWEyRn3bEZODqHWrwAcsq0llA
         6OfQ==
X-Gm-Message-State: AB4q+uGJCmGqcLt1J5bbFaYyz6KTBb816uWHc0pS9GtFCe6QuV6ebTkd
	WbonquFlEAFNMoN2l2YUq33k3Iqez5QNFiQO4Cz3joeQ/33IfUPQaHTW7PUa6qTTu3hx3+0BfB0
	QxQELBMN4gB2ZD+9baPhe87jJVb7s7AT0dfdf
X-Gm-Gg: AZFdTZcpl33t5eh5SfQF3pE51oD2APiOKne7TSnZ6n+8rIHmYbK9pbVSEucj4i4IYWi
	iRMXCJ5dvNnEkz1Qs4SCQ95sImYR7ltbLrpqz2zSiwhfDVziiBuJ1jV317bmMxddxFyQRLJR9Wc
	pqMJtzXXs+zlSQzVnzxXdbg5Rgc+2CCEAnzqgT+OxF9aEEvAN8n7ieszsXXl5rb5fKWp5RYvRut
	FcJEFaCbincIFclCaV7PFPLTHPqluuThikL+Ll87uEX3wDjmoNFsmLmmGgb4FxvtsxLSDmuCvKw
	zQtIJeVjjnycqDPFBd6//wYEiMk1xJRyAgQraBfOc8tRnh52BCw4NA/ewlBEgY+SoGDS6c6dcI3
	FP4txmtg75k9vQClvACtj9P45GxB0qvHvUo6HRxU=
X-Received: by 2002:a17:90a:d884:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b8ba800d0amr236481a91.36.1796935640132;
        Thu, 10 Dec 2026 12:47:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc3e79e9sm39093a91.2.2026.12.10.12.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:47:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 6B55E340648;
	Thu, 10 Dec 2026 12:46:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: jcurley@purestorage.com
Cc: linux-nfs@vger.kernel.org,
	trondmy@kernel.org
Subject: Re: NFS close does not block when server is unavailable
Date: Thu, 10 Dec 2026 20:46:48 +0000
Message-ID: <20261210204648.219067-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHeb9+=3d+yErB+a0rhW0v+n1kV348E+8veznYszXzkkbOMVJg@mail.gmail.com>
References: <CAHeb9+=3d+yErB+a0rhW0v+n1kV348E+8veznYszXzkkbOMVJg@mail.gmail.com>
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

Hi Jon, Trond,

On Mon, Apr 6, 2026 at 3:49 PM Jon Curley <jcurley@purestorage.com> wrote:
> On Mon, Apr 6, 2026 at 1:58 PM Trond Myklebust <trondmy@kernel.org> wrote:
> > close() does not need to guarantee that the data is on storage, because
> > POSIX doesn't require it to.

Agreed, but this is about what the next opener sees, not durability.
I reproduced the problem Jon described with two clients. The second
client opens the file only after the writer's close() returns 0, but
still sees old data.

Both clients used NFSv4.1 hard mounts of the same flexfiles export, with
buffered I/O and no delegations. On A (unpatched v7.4-rc6), I injected
NFS3ERR_ACCES into DS WRITE completions for five seconds. The injection
changes the status A sees, not whether the DS accepted the data.

  1. A overwrites an existing 8 MiB file and close() returns 0.
  2. B opens the file and reads the old contents. B then opens it
     again, truncates it to 5 MiB, and closes it successfully.
  3. The injection ends and A resends. B reopens and sees 8 MiB of A's
     new data. The delayed write undid B's truncate.

Commit aded8d7b54f2 ("NFS: Don't inadvertently clear writeback errors")
switched close() from vfs_fsync() to nfs_wb_all() to avoid consuming
writeback errors. That also removed the resend loop from the close
path.

What worked for me locally was retrying the flush in nfs4_file_flush()
while redirtied_pages changes and checking for writeback errors after
each pass without consuming them. With that, A's close() waits until
the resent writes succeed, B sees the new data, and the truncate
sticks. It doesn't change DS recovery or LAYOUTCOMMIT handling, and it
leaves the other callers of nfs_wb_all() alone.

> > The problem is that a system
> > that relies on resends, and that doesn't block new writes from
> > occurring is inherently prone to live locks.

This uses the same retry criterion as fsync(), repeating if a pass
redirties requests rather than waiting for the inode to become clean.
Repeated redirtying can still keep a hard-mount close() waiting.

If that sounds like the right direction, I can send it as a patch.

Thanks,
Tim
