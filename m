Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E067E606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HqUF7jJW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B240980748;
	Thu, 31 Dec 2026 13:46:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GpR5s_E1NXd9; Thu, 31 Dec 2026 13:46:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ACA6A80780
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724817;
	b=boF4L+kB7XzP4KEsUgl4RSLWzP8ykYdYQTD63dbGWAZggNfLp2I9p4rJnI2zwW2/R+j/
	 eTBU8eY8XbeUcHgFG2nWI9/s/Ts6aOVXqOJTPHgV/6qVypJOk+Z7Z48cCRkrmLMirIZvm
	 1AWpLUkERN+t4J85+TwoHFHPWx5BDbZWQKWjcgCQ5bZ00sXWcMGkZ4H3U1Two0/ZA+Cd5
	 An8ESINGuDAClPnCcEkONL3XhvXUhYtT8/Ea7kRTeT9IQCZzsaWJTjZP/p4/LpR05nsCu
	 Ho4MsCj1wdmSU/I+InWuUU96Pss489//HU/ZiLkFEpeL8gfowTtV8+UWNK9nUv0wj6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724817;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BtJUqTdVY+GmuGAB75MVhxGS8628dkdZymY2/XdhtBI=;
	b=OLA53HkBalgt3c8OAITNR3BgSLZY3klrGquqSOJhrUw0C3IkHuj0mKuVokV3FBsm6tLg
	 6xJnDAL4SWWvIPLZIqANV+0brmYXkHNtL7wIr+YfcrvFu8FFrYe/RASFNEl/gzUkscqcc
	 ei/gKgfyB2YNh3CsEUu5xlSmyUh2OW65LYn3VW0YEzXCUHy3G+51a9VcGaR1t77gN2qhM
	 Crx3DXutIAaUI1/9LFt+LKfLgyKmfyFIkxI8ERKnPPkgh3TyjbDs/5DSN3OziAB92KOmP
	 hZftByWkdfR0mVygmXKeMj8dBXNCohJC1acrDUfSIAySEsbHdbbzCvhb7BbN8+mcWJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798724817;
	bh=BtJUqTdVY+GmuGAB75MVhxGS8628dkdZymY2/XdhtBI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=HqUF7jJWJXT5vhIau3MTjsN5+CK57DG/Krgq8n1MvfHbA11Zy7XAl3uAueh4NdIu0
	 mqBiaunv/WFdAFSAWv0heSvDuiXmwJh8+KwIutOhe5fpjCGcZoUvOJQQURFQKo703+
	 vvxhpSVqj67C/V27LbG7xE078yUDDtEqVH/JacLqkBBd6HHmszHXqxm0Jd+tV62xKj
	 VjNnV7/IxZ6ekipzAVSmg2cAhT+GXevcncn/zKTvt+MghunCs+bCdUReTRsbbTFgDW
	 sRzwQX6xFWeqUGjzBhL9X+jUwugNxvaIepUnTtPh3K67Gmq1RFn/Wh7VohM5irrCyo
	 3amH8n0gIkDtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACA6A80780;
	Thu, 31 Dec 2026 13:46:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A260F43
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:46:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9FEA04061B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:46:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FuCRy_wm9HFo for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:46:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8F7DA4061A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F7DA4061A
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:46:53 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798724811; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:E6bE/Ix/2x26h/ARBJCJa2ATJAMn
 /kHYBsg2e44ZQqShovyNQ31W/0SCKuWXu4eQdkKaRidKv7Mp6bFhPkQ2m5VbanqfPuJnBHQ0u0X
 4Iz01jxa0XFowvBrtgW7AHBt/27Hb5KNHCbtSvR0xYaJR86uBi3w8Nrvq/wLLHnL39bAwZCJmr7
 9turbCHLo3Sx21Rriq7Hw8IrQLmboY5H8xXLhTIW+nBS3QDHK9YeKXO9Iycn373z4+DgdplZVRk
 o5zdBs9jDZtTGTNrkfq6Ari3WIzc07D8ttqOXwBblZDTlt9jQGglN27u6Fh1/CNSlbArzRE1mk7
 YG/va9jTNykHJw==;
Message-Instance: m=1; h=sha256: U6Nsx8ze2op162XOU+tIQEb12+N195+kO5LP2RBNKSY=:
 SI4d/qUi2UnloGxatCTUJdzKKEL/DEAPYQDD28crQ+Q=, sha512:
 T3Qq8iD5UiQFC1Yos04Dlb2JnIO1CvkbKiJrgoXuZjqUgOvyAsqVv9moG3R47dtYjC2V4LFUlmU9R+TfgVzHSg==:
 2t9j9EhvenEOqQJKvsdN8P2nPeylo8ZDQeOny9qnKzA76dAqATHpr85SUPr5lAGAmVSigBIVtkrU0/jEAPtvDQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MWRVb-1xpX4y12Ql-00PMJg; Thu, 31
 Dec 2026 14:46:51 +0100
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fiona Klute <fiona.klute@gmx.de>
Date: Thu, 31 Dec 2026 15:46:43 +0200
Message-ID: <20261231134643.1521168-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:LdvZepGhRn8P119kxfPqRjT4UKXMMDjS6ZdKGoswkOng+tSkggk
 LSGo4zu+AKPni2r7FPzb2uVMmdzEnE9CaZuY1CbYMot2CWKJd8MYaFRDd65RA9TFnVFIF0/
 6b2xxYY/9ION0+Z7sk5hX4Kawoyz39gZvmdwahNuS0Zh6hxfT5aKQqxl1mmMX8WyV3yKTIR
 xWFzOO//bWOJgvnvP2jJg==
UI-OutboundReport: notjunk:1;M01:P0:/YVTEO2Lm6U=;ljHkjXZ/tBt2RT/dRVFenn5IBG8
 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
 NfPas/QXEpLu5gw
Subject: [Buildroot] [PATCH 1/1] package/musl: add upstream security patch
 for OVE-20261229-0001
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Summary and overview from the upstream announcement [1]:

> OVE-20261229-0001: musl libc: elevation from CAP_NET_ADMIN to code
> execution in processes using if_nameindex/getifaddrs
>
> Overview:
>
> The netlink backend using to implement if_nameindex and getifaddrs
> in musl libc does not validate netlink data structures, assuming
> they originate from a trusted source (the kernel). However, Linux
> allows a process with CAP_NET_ADMIN capabilities to forge netlink
> packets to processes with an open netlink socket.

There is no CVE as noted at the end of the announcement due to doubts
about responsible handling of not-yet-public vulnerabilities. The
Fediverse announcement is a bit more clear about the reason:

> This is because MITRE no longer has a Google-forms-free workflow for
> submitting CVE requests, and offers no reason to believe Google will
> not take advantage of early access to vulnerability details through
> form entries as LLM training material which may then leak.

[1] https://www.openwall.com/lists/musl/2026/12/30/1
[2] https://social.treehouse.systems/@musl/117872469214191918

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
Note that musl requires HTTP basic auth for cgit (web UI) access (so,
the Upstream: link in the patch file). Guest credentials are listed on
https://musl.libc.org/.

 ...ainst-non-kernel-source-and-or-overs.patch | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 package/musl/0008-netlink-guard-against-non-kernel-source-and-or-overs.patch

diff --git a/package/musl/0008-netlink-guard-against-non-kernel-source-and-or-overs.patch b/package/musl/0008-netlink-guard-against-non-kernel-source-and-or-overs.patch
new file mode 100644
index 0000000000..1036df3423
--- /dev/null
+++ b/package/musl/0008-netlink-guard-against-non-kernel-source-and-or-overs.patch
@@ -0,0 +1,69 @@
+From 6e87820d545c37b79797c41c988feeb9295715f1 Mon Sep 17 00:00:00 2001
+From: Rich Felker <dalias@aerifal.cx>
+Date: Wed, 16 Dec 2026 00:11:54 -0500
+Subject: [PATCH] netlink: guard against non-kernel-source and/or oversized
+ packets
+
+a process with CAP_NET_ADMIN can reportedly send arbitrary netlink
+packets to the netlink socket. since the netlink payload is treated as
+trusted and not validated, this may yield elevation from CAP_NET_ADMIN
+to code execution in the context of a process calling interfaces that
+use netlink (if_nameindex/getifaddrs).
+
+use recvmsg to check that the sender has nl_pid==0 (kernel source) and
+that the message has not been truncated (in which case parsing could
+go out of bounds).
+
+Upstream: https://git.musl-libc.org/cgit/musl/commit/?id=6e87820d545c37b79797c41c988feeb9295715f1
+Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
+---
+ src/network/netlink.c | 15 ++++++++++++++-
+ src/network/netlink.h |  5 +++++
+ 2 files changed, 19 insertions(+), 1 deletion(-)
+
+diff --git a/src/network/netlink.c b/src/network/netlink.c
+index 94dba7f5..c8d354e2 100644
+--- a/src/network/netlink.c
++++ b/src/network/netlink.c
+@@ -28,8 +28,21 @@ static int __netlink_enumerate(int fd, unsigned int seq, int type, int af,
+ 	if (r < 0) return r;
+ 
+ 	while (1) {
+-		r = recv(fd, u.buf, sizeof(u.buf), MSG_DONTWAIT);
++		struct sockaddr_nl snl;
++		struct msghdr mh = {
++			.msg_name = &snl,
++			.msg_namelen = sizeof snl,
++			.msg_iov = &(struct iovec){
++				.iov_base = u.buf,
++				.iov_len = sizeof u.buf,
++			},
++			.msg_iovlen = 1,
++		};
++		r = recvmsg(fd, &mh, MSG_DONTWAIT);
+ 		if (r <= 0) return -1;
++		/* Ignore truncated or non-kernels-source messages that may
++		 * be unsafe to parse without further validation. */
++		if ((mh.msg_flags & MSG_TRUNC) || snl.nl_pid) continue;
+ 		for (h = &u.reply; NLMSG_OK(h, (void*)&u.buf[r]); h = NLMSG_NEXT(h)) {
+ 			if (h->nlmsg_type == NLMSG_DONE) return 0;
+ 			if (h->nlmsg_type == NLMSG_ERROR) return -1;
+diff --git a/src/network/netlink.h b/src/network/netlink.h
+index 873fabe2..3c33e2e2 100644
+--- a/src/network/netlink.h
++++ b/src/network/netlink.h
+@@ -4,6 +4,11 @@
+ 
+ #define NETLINK_ROUTE 0
+ 
++struct sockaddr_nl {
++	unsigned short nl_family, __pad;
++	unsigned nl_pid, nl_groups;
++};
++
+ struct nlmsghdr {
+ 	uint32_t	nlmsg_len;
+ 	uint16_t	nlmsg_type;
+-- 
+2.55.0
+
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
