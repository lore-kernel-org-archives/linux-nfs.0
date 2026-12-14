Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282104;
	b=Aj1WS3V2+WtxKnr1UEzSFe8iWkLoZ2JvO11ac6Dye/abYQKQ09dEO2EjRf/iWd2d+Z7R
	 VNjFO9WzvRxuraC9D5iaQUY+RxFl+yUt6Z/Bf2Jsx8uU1EBANHjSP25xdoJHWY+CewLgU
	 C58ueWxXbR/tfiLqD3yEJlJDO9xfUF5YSlRwO7reeg1cxJBpKYb9W9bnKh4kYfDU7N2aj
	 ONkyne7l8DH9FQwKy560VNE475FavFYAP7gu+KB5GitX3EY7bdBUT/JgSxYDTuq6+FAit
	 FCV1pCwuSmTyI5u+S1Fy5gl7pkrJhRON4dXtWYqvn2YBSlh+HvwK5pfuG6qFVSruPfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BVUFuNiZXI3Mye9F3y9CfaMZOJrgtNV+Ks3fXo44/lI=;
	b=swBqj7q3w68zp7fzRSTycWBrIvM8Ys4nyud0laiS+JssQE1B3BQ3JBL4Jmx6TIgHwwxs
	 3PnJmFQaaKhqifkiQXds922K7lWAOh8f13cElW5sOY4vRU6Xxon+IE7yCWehT4BX5QsMX
	 EvISCgHuq3BeuRWAyf2avmF4kU500/Rl7i/yMNrTB7cAtRxSz/mi+7CaN15tMEpKCB6bg
	 Wel+rXs9TWpst6HLhUmexWiEVMBHCKRByFunQZgHy5LwvJaY1AJVfoKOVnLwRPJtUDzCm
	 iIJMKVudi9fL3AfBFlUgWVwabbsHwN8bN1C5eKu24nb2f/wRUC6IsK1G1vpYgrhPGuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=WgVB5zLW;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26464606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26464606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=WgVB5zLW
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3874cf36e63so5924458eec.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282103; x=1797886903; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BVUFuNiZXI3Mye9F3y9CfaMZOJrgtNV+Ks3fXo44/lI=;
        b=WgVB5zLWquTnMzZBMrC4oRl0EtwAcGftsKx9CPbqdumjh99FMLnV7+u+fNHYpK0Yv+
         aabp8olwpG68VCwFslWnSajnYk2RaC/bmFMc198xP7AQmkCpa3iVF+W8YSCsuoGCM7Py
         yl+KuBr4P4cfJvm+33JJd2MXTfB5tcrJfrpyPsyLa6D+2nd2dv9HxXcCOoQjDsOyDbOt
         RAG5UQUOLZRrrvGc1ae5VGh0V7mNAFOpXaHIGRC8E3PVcPLR5nvG6+f5qC6HP78+kePp
         yFK+Y1S1ZggcdP5tgEQ92c2m8evpXjmXDRt+1w8iS6pzVyFZwDZxKc1iHoy5QqchrSLZ
         UTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282103; x=1797886903;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVUFuNiZXI3Mye9F3y9CfaMZOJrgtNV+Ks3fXo44/lI=;
        b=oFwiryHXjuE1BUn9PUJIp0jzvj4laT/1ScmB+U1n8X8Ad6PdWgUr4XLbUBF4pVRpOU
         EPU7PhRluO8rEAHvfD+OSihH6ojU2Ur9Iq2QBfxjMQXHnMK0C46+gslPrErysK21bZZz
         rIJg2U2m77WJjyOgVLQl8LsomJAGMlf6CSoUIw+26LVmhmKp84gTANuxJ6JeryyNmOCk
         dbmUvmsMLZde4rU6P6ZTkAvOpWkxWfshIlf3DxWXqEWJt4O1Fj/IhwHlF3Vv7R2a+2+F
         fa1hHaRXGjkEaKjMHZDZyvvQ+3155J4bO8UFhdyJj8QZBiUq6ajryiChCMB7Xk/E+Nni
         OdBA==
X-Forwarded-Encrypted: i=1; AL+hErGZjCczlnhUYMqR+kEE6lbsShe6hVVMp7Erm9nHgkrv9ag7jGH+cUgBbeqGOQElDonJmO5wgRF4N0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG50xyyoFAokbRIA9k1xDowyRiNl8yZwDsQWJ6ZwBZjAheg7mZ2
	6xKZt/w5UrmAPCVgdBwJMgnC06wf+08BVa/MI0SFd6+Sm0yP+uvsaJZ35oQrxC1TuAQ0a9a05X9
	xIYAhT8TUOZ0cT+cSXhnUdlN7JxhhyVPJIjZi
X-Gm-Gg: AZFdTZetqKv/53Pa6UlYRBb6n2MiWkODe66U0i3qPCpLHqC/RMVlfSFLP82lG0LK9bi
	8Z18tP+BDm/kgh1obgDAiI7aqsPNZlScFy4ZQENE4OBS8Rg5pNXKrx7QohKJBEoVTWy8Kj9LxRB
	y8Z5SpYz7/uxLb/L3Tkk8aYP5kSeG8GRqVHR5w5FPuVSQxWBwuZx3ryZ+q+6NRf/7ORrNZqZFmv
	3NiPpRd8TYIp6hg/DupkKxSdJSSoI4Wqm1xDrMgDz12PyNF5v7bMCf8HuA+ZRPM7eB1D7HAnrz1
	YOChYOiiUK1iHrsQYubCV2bP6SvVkezivI2yr+w7ZLbzTD+b6mPsoOlETcl9jVt7d6ML+KPASm2
	B68Haw14JZkNo0M1PS6Vley7sfmHnx1jD4ABYS98=
X-Received: by 2002:a05:7300:8184:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-389fc953506mr9069923eec.22.1797282102987;
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76ad6bbsm966685eec.10.2026.12.14.13.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 4035634180E;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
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
Subject: Re: [PATCH v2 19/23] NFS: add nfs_flush_notify()
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-19-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-19-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209144.3021263.14145783729329973431.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=1119;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=KEKN8yoC7uenJ2V4TsV/hpzalENsVkNNUw1s7PLO+Lg=;
 b=XyCzCJbSegqHn/lxmD1HcMB9HRABnKYSnodxmUCqr/bgC89cMn3vQagzlFWWx44nnWuCexPTN
 Z/L3ITjs6j1DpD8MnaDug092Eq58RNecNeYNZ7itAsTyt42SCo+0XZ9
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:25 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> The next patch makes the return of a write delegation wait until the
> data written before the last close() under the delegation is on the
> server, without making anything sleep for it: not the state manager,
> which handles the recovery of every other file of the client, and not
> a worker, which an unreachable server could tie up.
> 
> Add nfs_flush_notify() for that. It starts writeback of the file from
> the nfs_flush_async() work item, as nfs_flush_async_start() does, and
> sets NFS_INO_WB_NOTIFY on the inode. Once nfs_requests_before_close()
> reaches 0, so all the data written before the last close() is on the
> server, written FILE_SYNC or committed, a new ->writeback_done() rpc op
> is called, once. That may happen before nfs_flush_notify() returns, if
> the data is on the server already, and it happens wherever the last such
> request goes, so ->writeback_done() mustn't sleep.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
