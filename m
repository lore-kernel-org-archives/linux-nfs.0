Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105735;
	b=r2C0DQ8PI6zhJPGaPppcHN4P0HRdmkG02ExjEqupzCjXgLVDxJeC0HD1l7E+8D6IFKS0
	 xmoruGovgmXMm3pcwgKm9Smj+DKwmgbIxvxOGO2Aw1Ox8AbJpOxImmUFruwvUq+HcRZ5b
	 aVLH3qlR3o/cw1LeTJ6Ocik0/BPNuPdzXQnEC8ql4xExbEuXqKXD++g4bZFQuSU0gEQ0N
	 jY4jFU46tAAS48fvG5Y/Q5oniafwROIT8onhJ3oF/NvH4lyWYVjxPyM8fYiOR1VG57WVZ
	 DQVNDacBYz7j/Lsf4cdqa5HwywcTeiraYqxtPrK97KxWyyTj3JtGjvtPs38i+ndYX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q93MFsOHofeQW6wXW95t4y3IEHhIes81g9hah2WrkwU=;
	b=zJO4FZDFDMoMwHNPRbAXEengcEh9L0sEkdDAxmpIJlNXOgJ1zXjU/AuFOFDASwTa8iPB
	 1C+8JAxO3TpbmXb8aEfpHNdPsIC/e3Bo8POCCgLZBJy8SO3EQzUesitWU8pjczOUzAiwO
	 QTc02iNmd8NcMGh2xfMtC6aG1rmGXffzMSQ1I+ywgrv82OXfXzRV17GU/RsbnYyInTgsg
	 G7g81nMk0poW8EiHgDhpcMowLWB6SuO9YoeJvN5obWMsL8+FbbQv2npwzBu+BAgWNXzSY
	 1a+c/9+gYH+KlpxmRE9/EPG6GlD+l4w1kvzjzAeFS6xJvojPYe5WKw45Pt8YGxcpp6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9K1K5+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE876606A68F;
	Sat, 12 Dec 2026 20:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9K1K5+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF501F01562;
	Sat, 12 Dec 2026 20:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105734;
	bh=q93MFsOHofeQW6wXW95t4y3IEHhIes81g9hah2WrkwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B9K1K5+8+6rRa8THURvMr/nv3YDG4IH4E1FAYg7sXdSImgUZfiiysFKh4jnQhgZHO
	 bAwcdpLFReg/cV5JBwRXJoZrsO9v85QlDP+N/d4LwLXriuhT3SgZdst8a5MiEtjvPs
	 Tbj9iSYEeE1YyZLTgpottYXHc0G4KHAKuM7kY/0Af7v4FuVTQebCLPNa3u6+pFNsbO
	 YuYIab5IYcVVAPWAbRrterzvakwGr6Uoxqx+bywiZ8WK9U18zs/2sRWfewKJwAP3UT
	 RNFI/oDK4io1wCHxCvkUfvRXMSexcwiwcsHnBYKUWR7sENMedZI0oNTTAu9Jy03okK
	 Q+bWCkGZvyETw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Yang Erkun <yangerkun@huawei.com>,
	Trond Myklebust <trond.myklebust@hammerspace.com>,
	Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y 0/2] NFS lock list traversal fix for 6.6.y
Date: Sat, 12 Dec 2026 15:01:48 -0500
Message-ID: <2026-12-12-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-nfs-lock-66-v1-0-2814bee51922@certik.com>
References: <20261211-nfs-lock-66-v1-0-2814bee51922@certik.com>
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

> This backports the fix for CVE-2026-72472 (nfs: use nfsi->rwsem to
> protect traversal of the file lock list) to 6.6.y, together with the
> prerequisite it depends on.

Queued the series for 6.6, thanks. 6.1 already shipped the fix without
the prerequisite, so I've queued the prerequisite for 6.1 as well.

-- 
Thanks,
Sasha
