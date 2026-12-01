Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124118;
	b=lDL5wVb5z+llo9v1I5CuLvO8LaIpLFzFiK85SP6GAr4qwnhKVWVfSW5U4gsG2yKpCXR7
	 ughl4bIQRkYkjuu8jCj/5aofAFYJoWrEiLrtJ7pTdlrt+UVKNRcXUej9Y4ow5SofpAGNl
	 R9NJT34vXOj6I/D3bb6Z53UAVOlzBCkOx7VDHn0VldzzE4gms17GCVP3K02lZjsTsThAT
	 8DxY45YLGSDfcPlVYrWl2TjahnCNAqJR2M1ovN/1xSXqGtizEw6JAFaAUV4fem5RKmi1r
	 MyyYV23qnRMNlPEUdMmbQVC11lPPLGppgCF2CdmuZ7s4pXJ8AVFa124FTrSymfxBs7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7UvPaGUs2j6iIPf3xVABIxOFAAgNAuaLTBb+J+FQykI=;
	b=eEsGuJS4G1xdjcOqyMlLTRTlYgofwqGrAaI52VRJoKOiEBN1BRvRb3Z8JteNrVEU5AbI
	 +i+pZH4/6c4h3D+ivDBIdOI+ib+1vFy3Rz5iHoJ3iTbGWnm1+HfzIpPvNkAkTXoVpnhL9
	 jVk9Sz2WhB2zASApoIcrekA2/R78de6zdNbTpvmJrfSMS7LoOw1vwli/5SZXuaCvv3Nvc
	 ddtwSG6LQNYkBBtYUNWyYMGHdpFYGCyzEL/fuaggpRYdog0R2oOyDJDIMp1hxgIz/eFcO
	 8yz9AsFirxx1GW9k38v8IR8baVmXaINO7BnLRIByh7cvejqOYwtwcX5/YhhE02yvbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=PErx3Gjy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A80606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 11:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=PErx3Gjy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so748331f8f.1
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 03:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124116; x=1796728916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7UvPaGUs2j6iIPf3xVABIxOFAAgNAuaLTBb+J+FQykI=;
        b=PErx3GjyMO1ZqWxeNjxBBGcdxwe85S08OPjESCmBkIulNTHVtnTGYEWQDuhbF1+P+a
         ggVLma8BETiUYW/Qr8FGGtRHA2lwoIL4boGSEYxIOKJ+uv6jIJH9wHjSB+CUQq88OMwM
         TJl0XPwXdIdG+X+4PYSNFfyDNrc6WxA75xoduzsJFEv+mXHdsBtq6kSQj6HLc1xWvKzw
         BEfcwlv19wPRBFikKzP/bFFcYSEMPcUkfgPIvghxVUu9G0GfH75WQIUJ5iBM68IOGoKH
         EZMJw6ndMRaVR8ZoaoaLQ/eS+0xoQdhffoY7gkDuLloi/JpLWTLWjfOTbCW5NOx+vgIy
         1PoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124116; x=1796728916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UvPaGUs2j6iIPf3xVABIxOFAAgNAuaLTBb+J+FQykI=;
        b=RzNFh4jNs7H2lxfAHBOuWabnPGlU0q6yX8g2L0YZrNgL/8NE/07K/KhdgYzcRoS1S4
         l6+7ZKeZyjLsdqt5H1hu2dGBDGCwK3dq/msZAZBBpSInoZbMhjRt/BCKAjdSm2Azg2Ut
         iT6BzhxRD9y7ch8xN1BOWkH2/n9Rgn/Cz07VvoZFKPfBZ9MKEo5S9iKRCxAyBVlYru8T
         yJx37lIFgrAc6pl3B3otB51+w5EtrELnLHayqDGN3vwzUAFNOlIO5YpXjP3ymN6+VvJg
         Yv33LQEGXDM1EauaHjfM45PVKl1rsNBagiZLtgfPqaxNXvEr3yEg0u4dwqQYO9rmLbVK
         3LGw==
X-Gm-Message-State: APuU4Z9FF2Xho9J+UqvE7PBS0JTPGSOH3Wvf+LSPEMwiUhipenqzQ4dT
	h7s+svsx/z2lT5chnPhBe0N0vZFatmQF2GwT3GFJ7GiWF+gVjSRnFfIZqUDl0xQhYyrg3nIUkaa
	urj7O
X-Gm-Gg: AZFdTZf89BQYTQJt7X2+C8Ws9ceZ85amwuElf6WIyJOOzexqOQlZf0Oim7iqIsAEzog
	I94pN1cuIp9nEwNTFkSeXuF6PkxS5ik/AxUaz8SLb4RcNx8oZgxdjfQMt/eulG/IX9ZmOuUhoYy
	dDsYAFt1kJ31u7X2fEYU8uvzwTfUNavM2ElT92MC726+RMUD3PGDTD9cPNBkuDU25osnFaZhPd4
	r2m9Pz6XqC2RtqfKzA+cR0TjaKdSATB60HDjQfYp568EZDrUokXryZIpF+WuF5aEpuKbvl8Zten
	3haVWr/wvxJMVzfMTamT9cekSz0eDGFxjKhE8MQi5JarJy4ZnX/efVKAZK9d1qTROBtNhoOhp2y
	WuXJwnLhpP8Dk+tFvaONbeqnvg9YKzNfPZ2mJOv7wDcouxAaZP9UmVnJtMLiFDEQ3pdECqSxYwL
	z8jEAs90/pNg8gInzQ8DFQPTbtrlTEOCfCWORr4p7nkN9XJ2u8lptC4Js3gxvhFezO7K43umapX
	7wS2Gdh8eBoOo4IjXAdbrFNiGbWnG1Q6QBoXP/XzzQtFIsIzxHBU0I5Wk/UKKSBLm3wIaYqr1zG
	tFmU1IITaO7jok8/mV84P9cI0fobz1noVYJt3svZ7zbskDW5GFt2OaG6amsXX/bMdyWWpiPxX9p
	EzEA=
X-Received: by 2002:a05:6000:22c8:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4abb0d52547mr73009873f8f.16.1796124116410;
        Tue, 01 Dec 2026 03:21:56 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:21:55 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 0/6] NFS: O_DIRECT aio and io_uring support
Date: Tue,  1 Dec 2026 12:37:13 +0200
Message-ID: <20261201103843.2855815-1-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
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

From: Avi Kivity <avi@scylladb.com>

This series completes NFS client support for O_DIRECT writes.

Support was mostly there, but NFS did not communicate well with
aio and io_uring (IOCB_NOWAIT/FMODE_NOWAIT/FOP_DIO_PARALLEL_WRITE)
and scheduled work even when there was nothing to do. In addition,
the series prefers io_uring task_work to the knfsiod as this avoids
context switches.

Before the series, io_uring punted every write to its workqueues
(due to lack of NOWAIT support). Linux-aio initiated writes directly,
but all of them completed in knfsiod.

One thing is that task_work can now take the inode commit_mutex. It seems
benign to me.

Performance is up 16-64% against loopback knfsd on tmpfs. Detailed
results (written by AI) are available [1], both fio and my target
application, ScyllaDB.

DisclAImer: Claude wrote the patches, I reviewed them to the best of
       my ability. I have kernel experience but not in NFS.

[1] https://gist.github.com/avikivity/110cfc22f2c5381e473423437e9ca210

v2:
 - new patch exporting task_work_add() for modular builds

Avi Kivity (6):
  nfs: complete direct writes inline when nothing is left to do
  task_work: export task_work_add() to the NFS client
  nfs: run the direct write completion tail from task_work
  nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
  nfs: advertise FMODE_NOWAIT on writable files
  nfs: set FOP_DIO_PARALLEL_WRITE

 fs/nfs/dir.c       |   4 ++
 fs/nfs/direct.c    | 118 +++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/file.c      |  26 ++++++----
 fs/nfs/internal.h  |   2 +
 fs/nfs/nfs4file.c  |   5 +-
 fs/nfs/pnfs.h      |  19 ++++++++
 kernel/task_work.c |   2 +
 7 files changed, 162 insertions(+), 14 deletions(-)

-- 
2.56.1

