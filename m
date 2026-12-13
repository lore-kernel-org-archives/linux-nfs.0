Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181216;
	b=MTmZRd8amoGu8mKC/bqonjLn2Z5a7I6GZe6ME2Ow3JwTu8te5qCBEofekqarmbgTzEDb
	 UorJAuFO1toyzUS6bzoGB5ZNLNoKCWgr5a0vw/oiQtmkUUR0KZV5Ss/eK5rTeafZwvIQl
	 ZxEBtLLLKFL2SD9YbpnOkDh5a+zhsp4YGc9uH0EJ99+zTjTzCknJoOZXZi5N+Z09AvGtC
	 31fIJE8oPqE/rclCV4kHhLbfl8AZJ9S9gpt9xUolUt6hWPhJDpL/Cay/zHud1Y6e9WtKW
	 C9l/ERS1nLDQ5UsoL57Lwy4snMx8e1berpyDg85x8aZtZee74/Vsv2FRkGPqD8HZUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SOeI6J4G47FKovm3rJFTPHHV+aqSpsATAtd+lGFwkaI=;
	b=CVFboqTf6/lvVoC092yI9xmZh5WLHGVcm0cptYwql1CVB2/6VhjNo09Dzx0d9LQ16ZJe
	 AVwTrdEWVsECoLPA97C2C3HU3u9pYjfhHTOnIDEe4C2y+4GUlsmi3Xzh3lw1A/el/Gg9q
	 aSVieeYWD074GBaXNkL41OaIc/71Pfm1PxhMOffJHfaJMKEwS+mc2Vah0TEQeFL1WqX5l
	 gTaBojfnVSVnmt8U9VNez3CcsUHPxx6vhE2vurnDoWjMl7KF7TwWFKq1IyCHuS+ig49hl
	 2/I+g144jHBPKLKT54RA8L+5U3sDlZVpKeOrDXkDmJn3La8MUy7maJqMmJhuusxcpgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi62vbH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83924606A32E
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 17:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi62vbH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED3B1F01562;
	Sun, 13 Dec 2026 17:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181216;
	bh=SOeI6J4G47FKovm3rJFTPHHV+aqSpsATAtd+lGFwkaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pi62vbH4B23t3+fp+jpvezk6cCsHqzPvQzHcMbrK2Yey11l5V9wObrBIaWBnjVAyA
	 zDIT2mTXhvDYoqHg4A9s0tiDri304kge5u7/sF15QolYZN6tJ1NJyKinIsVEqsI5l5
	 cpuQDpwv2Lcsiq0cUt3d2HIdPFWBlhWdFl0IIpbA37B3Sq2oq8k3EiyBL2DuIxvBwq
	 kesdKYnJxO9XQjn6pTA3S6ZXKhxhiJnVzu1EDzjw3S78RJSS4C1Yqo77SbFisth+g5
	 foct/7fvTZPAyOOlk4jEo5oRxVTiEc99xKkO8QHyRXrPJFgL1W1CKd+ehDU7OOzcmW
	 eXbFiczTbkQ4g==
From: Chuck Lever <cel@kernel.org>
To: jlayton@kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFSD: Do not WARN when a cached reply exceeds the session limit
Date: Sun, 13 Dec 2026 12:00:12 -0500
Message-ID: <179718118793.83750.9571771626580186997.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213011859.6154-1-ihopenre@gmail.com>
References: <20261213011859.6154-1-ihopenre@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 08:18:59 +0700, Lee Seong Hyeon wrote:
> nfsd4_check_resp_size() fires WARN_ON_ONCE() before returning
> NFS4ERR_REP_TOO_BIG_TO_CACHE. That status is the specified outcome
> (RFC 8881 Section 2.10.6.1.3) when a client sets sa_cachethis and the
> reply will not fit in ca_maxresponsesize_cached, and the client picks
> both values. Commit 47ee52986472 turned the earlier
> WARN_ON_ONCE(nfsd4_has_session(...)) into this unconditional WARN.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Do not WARN when a cached reply exceeds the session limit
      commit: 390422992d16958969b27e780ed62f04cd0617a8

--
Chuck Lever <cel@kernel.org>
