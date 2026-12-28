Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426642;
	b=cFHE19HExFV8Zud4HGWynulqFf4K8GLgqUll3IJRei//+YU4m9KSQ9RjIGWW1kO4l18V
	 +AabDgEaH7MwM5lxu7AGQ9voTkTGF6XOa4gZaQhbhhLwfjF2GPPvs1zUBhp+tJgOAXPnb
	 AUPPCRQUoDwHwePqW75pSmYD1ldo+uPdmEI4uTv1c0ozKVwBGcFwuPMldblTGe55s5fUA
	 7LzUBW+0n0GaOATkIt8ZhHs7p0YAKxtg0HwFroclpcN0RUwPhPExi9C3WhXqG4AcAFXoe
	 h5LVjRyIXSxaBSrcJf8yNB3G6NT8VbmHgmj1o8u7A8YDEX1mlvLQSVRfI4dr7nK4Bcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uOqlkrsPRMTgp31tNHIEYvxI9eBttRJMWtNA71WKx9k=;
	b=cSUCnkTcFir6b8WnnfC5NLhhbD0LGAFs4JjgPyWfcYkYvtosGiLbDrr32a145s/moOKr
	 N1ndlfetB9HbpqENTJuxCT7ASULcVwB12yDepigh0XwyVGNDftwz4FF/QmVWDsD6mdQNN
	 BCb7GegDA/ouUJzq60T/laowevLLb+p08WyBSYJEsUL4QYyvDL1QbxwwoDtLBRQ+l+X0T
	 YeY+kgY3fb1NHr16r3+tFVExkmEHkxti7YpA/64xlwpXnTNB0t2o1CZGIRYEVE4umrtUV
	 kiPky13I26FZuQMG5CnkgJG4W46JRnZyqE7+cYE0joiAeVNmwZn9zV+P9e5TDUI5+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TI8Pggmx;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F86606A689
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 02:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F86606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TI8Pggmx
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f156ce1844so2688027b3a.1
        for <linux-nfs@vger.kernel.org>; Sun, 27 Dec 2026 18:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798426641; x=1799031441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uOqlkrsPRMTgp31tNHIEYvxI9eBttRJMWtNA71WKx9k=;
        b=TI8PggmxPiZ4SPZhNZ9dgP7gO+r0n1k8LUTsTAmscn0tGdelcOg8KLf+XzdYlq6LyP
         lNcy0Q2mcOumZxihvzDQc7IXGuYgzMjTipFLt8rD5rkfBh8VKLycHbSxhDiv1ysb9fj2
         Qw8B5DA7WCoV8xAsbGEvZW5nJm9Q2tM4P/61uqVLH3bMv9Homl5SZ9cWo/eVauzZM+Uy
         1IgiDj60VvFitV/1iLNZcITZMkYRIIdZNfmeM2MiFTDgfOXImId2JaKsb3x6QQZOPrsO
         DnwBF6FMn/eHxOZD1sOHg4DnNrK6ySdYUu+DkOI+r3hAsn+3A523meDUN+ueA0xiRGFL
         UQBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426641; x=1799031441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOqlkrsPRMTgp31tNHIEYvxI9eBttRJMWtNA71WKx9k=;
        b=sn9c++HNTxf6+3qylaeRHFcfSdOMfzrU5kdaSwe8IK7HXqAHUYp8khirDEjaADlueH
         WnrXWsDUqTJIlpycbKyhZAOeCHlWDjeyGXym0J0ggEHJ2SeoHCMSnqdsz75dkhq+xem0
         UjAR21V2FGguSJ84YCsk5nu7CUeZIfn3/M5kPXzWmO4RJfee8oliP122Xyo31pTfhErx
         f7ila/kzkdIeWOPx8n4ibpaOIF5Wsl9b9OKDUfGPXH2yY5qDC13b7Nh0uzT11TTiBk0d
         SItRO48aT3eTF0JRvNw7R51IzWrVSzFSBQWIofXCJLH3Z6bjQrZYn91y7QtXemE5Yqn4
         55CA==
X-Forwarded-Encrypted: i=1; AL+hErE1BngVxhXjNGUiGp6zgJ9mqQQIri91hzFhKenPj6ax8i5eJ3WKQhoW5aLd9EuvsF9i+GrQ4WAnMTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFex1z2Fm/UTTpyWuuF4WVDVHsnZboSNhhALqUmgwXv8VBje5n3
	Wh+ZhItot5W8aCGpwW/WvHJL8OJ3kU8rxm4ZMoOGgdEohH0zblPhKGo=
X-Gm-Gg: AZFdTZdedYS0FqxVcsXP5Y3aTX6fONVTKDN4UVWzGzxgm+OeNNKeTMdpm/6BDGRFU3O
	vMHLrs1v14PSHliFo/1E+n7UjUhGjn9j5cSecFkQkJZNi9gr4pQbWjykAVAIx08dyjowc3XhXTL
	NFhzUnOi7rG333OOh/DIYhm57Rcz6SIyuidyU5J6xiii0CzVJ2H5NYnmpcztHNFkDJiXwxc+VnX
	PJAK/s5X8Zhi5roGDI3TsNEwlmSR+2DrHN+mNrXFi8b3d3JGwpJUsLeoFRc51B35GegSUM5lnR0
	oT4imk2HvBnvgxNDT/BdTVuqHVFiOQYBuHt2GWToER6YcytkekUXcwFHg0k1wsWKQvIypDUB2Mi
	+uRnisLl/RVFWzr1DxHB31AyX6MEAIi/6pwgPPGRjZ3IUpZIQjNl5ETv3nAiZ8c39xk7MIfUg/b
	4Wqf6FIV/xYbWwIF/rzrflhPCPkJWqEdjZVljuBKJW6Q9BXCMa9ebpuYB/tGjrzQwV9cVHce/EH
	i4TwI0zcKOgsmDqrmcx4XJm130ERGtZuvhmOn+Yv9RhCqb02H8kBMMi22AmgZN3gNfVJqtCvzQP
	lAVjFqZfz5h1qg0k4zpWcR+p+72xTFAPWPJL/yxs2BRG4q5mg/YYtZcO80hbiCNczJc7gGuwfDM
	DD9eHj2ebPHSgBS6aew==
X-Received: by 2002:a05:6a00:2ea6:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8f274dfeb9fmr13685609b3a.39.1798426641177;
        Sun, 27 Dec 2026 18:57:21 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm19322278b3a.42.2026.12.27.18.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:57:20 -0800 (PST)
From: dangyuyan <dangyuyan0427@gmail.com>
X-Google-Original-From: dangyuyan <2020212063001@cuc.edu.cn>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [BUG] nfsd: user-triggerable WARN_ONCE in nfsd_nl_listener_set_doit() on duplicate NFSD_A_SERVER_SOCK_ADDR
Date: Mon, 28 Dec 2026 10:57:06 +0800
Message-Id: <20261228025706.1990-1-2020212063001@cuc.edu.cn>
X-Mailer: git-send-email 2.39.2.windows.1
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

From: Yuyan Dang <dangyuyan0427@gmail.com>

Hi NFSD maintainers,

While fuzzing the nfsd generic netlink interface on Linux 7.3.10, I found a
deterministic user-triggerable WARN_ONCE() in nfsd_nl_listener_set_doit()
(which panics systems running with panic_on_warn=1).

Root Cause
==========
In fs/nfsd/nfsctl.c, nfsd_nl_listener_set_doit() handles listener removal by
setting `delete = true` when any existing listener is absent from the new
NFSD_A_SERVER_SOCK_ADDR list, destroying all remaining listeners via
svc_xprt_destroy_all(), and then iterating over the user-supplied attributes
to recreate them:

    if (delete)
        svc_xprt_destroy_all(serv, net, false);

    nlmsg_for_each_attr_type(attr, NFSD_A_SERVER_SOCK_ADDR, info->nlhdr,
                             GENL_HDRLEN, rem) {
        ...
        xprt = svc_find_listener(serv, xcl_name, net, sa);
        if (xprt) {
            if (delete)
                WARN_ONCE(1, "Transport type=%s already exists\n",
                          xcl_name);
            svc_xprt_put(xprt);
            continue;
        }
        ret = svc_xprt_create_from_sa(serv, xcl_name, net, sa, flags,
                                      current_cred());

Because userspace is allowed to include duplicate NFSD_A_SERVER_SOCK_ADDR
entries (same transport name and sockaddr) in a single NFSD_CMD_LISTENER_SET
message:
1. The first entry creates the listener via svc_xprt_create_from_sa().
2. The second identical entry in the same message finds the listener that
   was just created via svc_find_listener().
3. Since `delete` is still true, it hits:
   WARN_ONCE(1, "Transport type=%s already exists\n", xcl_name).

The WARN_ONCE was introduced in commit 61b490d48618 ("nfsd: fix management
of listener transports") assuming no listener could already exist after
svc_xprt_destroy_all(), without accounting for duplicate attributes within
the same netlink message.

Kernel Log (Linux 7.3.10, Not tainted)
======================================
[  143.761907][ T9351] ------------[ cut here ]------------
[  143.761921][ T9351] Transport type=tcp already exists
[  143.761926][ T9351] WARNING: fs/nfsd/nfsctl.c:2207 at nfsd_nl_listener_set_doit+0x1e2f/0x2520, CPU#0: repro/9351
[  143.767766][ T9351] Modules linked in:
[  143.768567][ T9351] CPU: 0 UID: 0 PID: 9351 Comm: repro Not tainted 7.3.10 #1 PREEMPT(full)
[  143.770152][ T9351] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[  143.771814][ T9351] RIP: 0010:nfsd_nl_listener_set_doit+0x1e32/0x2520
[  143.790970][ T9351] Call Trace:
[  143.791596][ T9351]  <TASK>
[  143.796304][ T9351]  genl_family_rcv_msg_doit+0x1ff/0x2f0
[  143.800415][ T9351]  genl_rcv_msg+0x532/0x7e0
[  143.805413][ T9351]  netlink_rcv_skb+0x147/0x430
[  143.809790][ T9351]  genl_rcv+0x28/0x40
[  143.810833][ T9351]  netlink_unicast+0x665/0x960
[  143.814222][ T9351]  netlink_sendmsg+0x88d/0xd90
[  143.819007][ T9351]  __sys_sendto+0x4c3/0x510
[  143.822851][ T9351]  __x64_sys_sendto+0xe0/0x1c0
[  143.824783][ T9351]  do_syscall_64+0x112/0x740
[  143.825653][ T9351]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  143.840419][ T9351]  </TASK>
[  143.841061][ T9351] Kernel panic - not syncing: kernel: panic_on_warn set ...

Minimal Reproducer
==================
Compile with `gcc -O2 -o repro repro_nfsd_listener_warn.c` and run as root:

```c
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <errno.h>
#include <linux/genetlink.h>
#include <linux/netlink.h>
#include <netinet/in.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

#define NFSD_CMD_LISTENER_SET       6
#define NFSD_A_SERVER_SOCK_ADDR     1
#define NFSD_A_SOCK_ADDR            1
#define NFSD_A_SOCK_TRANSPORT_NAME  2

static struct nlattr *nla_put(char *buf, int *off, uint16_t type, const void *data, int len)
{
    struct nlattr *nla = (struct nlattr *)(buf + *off);
    nla->nla_type = type;
    nla->nla_len = NLA_HDRLEN + len;
    if (len > 0 && data)
        memcpy((char *)nla + NLA_HDRLEN, data, len);
    *off += NLA_ALIGN(nla->nla_len);
    return nla;
}

static int get_genl_family_id(int fd, const char *name)
{
    char buf[512];
    memset(buf, 0, sizeof(buf));
    struct nlmsghdr *nlh = (struct nlmsghdr *)buf;
    struct genlmsghdr *gh = (struct genlmsghdr *)(buf + NLMSG_HDRLEN);
    int off = NLMSG_HDRLEN + GENL_HDRLEN;

    nlh->nlmsg_type = GENL_ID_CTRL;
    nlh->nlmsg_flags = NLM_F_REQUEST;
    nlh->nlmsg_seq = 1;
    gh->cmd = CTRL_CMD_GETFAMILY;
    gh->version = 1;

    nla_put(buf, &off, CTRL_ATTR_FAMILY_NAME, name, strlen(name) + 1);
    nlh->nlmsg_len = off;

    if (send(fd, buf, off, 0) < 0)
        return -1;

    char rbuf[4096];
    ssize_t n = recv(fd, rbuf, sizeof(rbuf), 0);
    if (n < 0)
        return -1;

    struct nlmsghdr *rnlh = (struct nlmsghdr *)rbuf;
    if (rnlh->nlmsg_type == NLMSG_ERROR)
        return -1;

    int roff = NLMSG_HDRLEN + GENL_HDRLEN;
    while (roff + NLA_HDRLEN <= (int)rnlh->nlmsg_len) {
        struct nlattr *nla = (struct nlattr *)(rbuf + roff);
        if (nla->nla_len < NLA_HDRLEN)
            break;
        if ((nla->nla_type & NLA_TYPE_MASK) == CTRL_ATTR_FAMILY_ID)
            return *(uint16_t *)((char *)nla + NLA_HDRLEN);
        roff += NLA_ALIGN(nla->nla_len);
    }
    return -1;
}

static int add_sock_attr(char *buf, int *off, const char *xprt, uint16_t port)
{
    int start = *off;
    struct nlattr *nest = (struct nlattr *)(buf + start);
    nest->nla_type = NFSD_A_SERVER_SOCK_ADDR | NLA_F_NESTED;
    *off += NLA_HDRLEN;

    struct sockaddr_in sin;
    memset(&sin, 0, sizeof(sin));
    sin.sin_family = AF_INET;
    sin.sin_port = htons(port);
    sin.sin_addr.s_addr = htonl(INADDR_LOOPBACK);

    nla_put(buf, off, NFSD_A_SOCK_ADDR, &sin, sizeof(sin));
    nla_put(buf, off, NFSD_A_SOCK_TRANSPORT_NAME, xprt, strlen(xprt) + 1);

    nest->nla_len = *off - start;
    *off = start + NLA_ALIGN(nest->nla_len);
    return 0;
}

static int send_listener_set(int fd, int fam_id, int count, const char **xprts, uint16_t port)
{
    char buf[1024];
    memset(buf, 0, sizeof(buf));
    struct nlmsghdr *nlh = (struct nlmsghdr *)buf;
    struct genlmsghdr *gh = (struct genlmsghdr *)(buf + NLMSG_HDRLEN);
    int off = NLMSG_HDRLEN + GENL_HDRLEN;

    nlh->nlmsg_type = fam_id;
    nlh->nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
    nlh->nlmsg_seq = 2;
    gh->cmd = NFSD_CMD_LISTENER_SET;
    gh->version = 1;

    for (int i = 0; i < count; i++)
        add_sock_attr(buf, &off, xprts[i], port);

    nlh->nlmsg_len = off;
    if (send(fd, buf, off, 0) < 0)
        return -errno;

    char rbuf[4096];
    ssize_t n = recv(fd, rbuf, sizeof(rbuf), 0);
    if (n < 0)
        return -errno;
    struct nlmsghdr *rnlh = (struct nlmsghdr *)rbuf;
    if (rnlh->nlmsg_type == NLMSG_ERROR) {
        struct nlmsgerr *e = (struct nlmsgerr *)(rbuf + NLMSG_HDRLEN);
        return e->error;
    }
    return 0;
}

int main(void)
{
    int fd = socket(AF_NETLINK, SOCK_RAW, NETLINK_GENERIC);
    if (fd < 0) {
        perror("socket");
        return 1;
    }

    int fam_id = get_genl_family_id(fd, "nfsd");
    if (fam_id < 0) {
        fprintf(stderr, "failed to resolve nfsd genl family\n");
        return 1;
    }

    /* Step 1: Register an initial UDP listener so sv_permsocks is non-empty */
    const char *step1[] = { "udp" };
    send_listener_set(fd, fam_id, 1, step1, 2049);

    /* Step 2: Replace it (delete=true) with duplicate tcp:2049 entries */
    const char *step2[] = { "tcp", "tcp" };
    send_listener_set(fd, fam_id, 2, step2, 2049);

    close(fd);
    return 0;
}
```

Best regards,
Yuyan Dang
