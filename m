Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954E2606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 06:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cbTeg0yc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=eDUR8JSy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6359F608A9;
	Wed,  9 Dec 2026 06:38:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0amvG0t6F7SN; Wed,  9 Dec 2026 06:38:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8EDE9606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796798314;
	b=PdcJp72ZiMqG6Td4RkQJKZMRMi0mhXlM/3/VJb/Sp+HfNQ17/uCxG2ZvE6jCqNkUi/2E
	 iyhENGtO9DCkGpSTJlxjhYSLPraYCYm640E7E93R22gOUnoXkJRUYX1gEH/BbHuc0YFcU
	 H5Gft+vblAOAGTMs4c/wbFJx5ty5CqHb/KZ/SHLZONwda/VHqYL3LB+LuPljc/dXrYeGM
	 3sCP7APeaLKqaLEC2IPSVZ+cBZVRbWPOn9BYP0KMBBXF1H59XhsZUagNVe3xNsmessABh
	 bcS3m45zHlPtdYzFqSNQNZ5x7FPcCAxyQfNptNu1rngNxAbsbxYbv+60/7djW3MWceQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796798314;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=S7+noisZsDckmmzsdG8rYeeaLEqAJw41Mrwbqls0/1c=;
	b=glKOHf2bQe1nDNZxdfEKf4EkRiH9tPSsbtkj7gQGDqF9JQf8vHd6sDX6jltKV9D0nx52
	 LYJJ5ou4nuXvpg1KIIYHcwRvENnXHldwD6OPHFaCYewPg4imRRCCzANwil+0p14mqQwRw
	 lRy8EDOrhccn4gAPLdczkj5tdQFTjREOyjinJLKZSh5qn6QdMSqQNseBStPVWXfLSXH00
	 Hr9ZhzGAsH80JmuXqrzZqLDFcSIIMKvdRr5JlRV4UWsF8gLezG/QcD7tPbDTQo49qeASb
	 dIv6fiOtW08Ab99M4ZIdDUPM4VrttXuLS+vEczRNyrih9BVeQJrrg5NJewzahBneMuw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=eDUR8JSy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796798314;
	bh=S7+noisZsDckmmzsdG8rYeeaLEqAJw41Mrwbqls0/1c=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cbTeg0ycscG6Ljjpc769w/Tu3RkuD/Gq0uqIiR6SI7rFS6pPS/KDE8qWv+UXfgmbO
	 vPsgIkWTEtMjMORGe1MjjBmAgtvIb8jAoSTuQAqgdRX3H6r/Qpl1g+3Vh/GOVJH6Wu
	 eE2GSZRP2tnSfjr7Y4BKZDQ1wUN2TDDzFPVaERjnpyrwg2GYXWJ38yzN2vB6GkDCoD
	 ID/R1unMSm5/hOvszcLxCYFgAOM4KuU/w3AI27ZlFouGSY16m9qJRgfewIlgm7fKKB
	 AQfJHpX9w9yN0JE1hCIDVbJ8eZyehIACgC/7dWWZytLVf9plWOsVVTWYFasdq2ueJI
	 Yy3qq/aIRq9eQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8EDE9606D9;
	Wed,  9 Dec 2026 06:38:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C296A14
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F1938606D9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S5ELAJp6fEV7 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 06:38:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E843E605D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=eDUR8JSy
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E843E605D6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796798309;
 bh=KQ4ZWbkvqoAfrYPZfbhETLs0dByfYMBIfu7VSG4lb1M=;
 h=From:To:Cc:Subject:Date:From;
 b=eDUR8JSy6jN2zVSdhUCYg+GleaIb9JGPagFv3Go6736AA0lemY8zFhrhQooWZRy+n
 R8jPnJRuKZ1ySUqKzbLSrTLKcgi+nep7/JbOGc5PqggDz0jzeRfX5ZlmTbDrru/ELo
 lbUqZPGD18MhRbmN1xhyE5+HS9OgfWWtenUSBkW0thEh1BwQ/Q/uHUsGX4/7vXaVir
 4zKMcvr+E+zU00PorB+iayg+Bai6f7pnPqB4Ysg1wPcYP9u0ztkV+2AHnYgxHoS0hB
 4qCQAW16c3zQTtbSjCLexH0o1k9cX0+y0gxQO/q9HE3E0oSyRH5VIr90zC6XZdJP/e
 8jCswkBlBO97Q==
X-KAS-Sym: v3:f51bdf72230551df:CKdKPk+MRhofm102B9PBN/o6GFG/B8/mRZuXBYP+vtxsx
 tXwM2153I3SqRspQ/WerfwIh9pPwQ9k1xt9oULiLHU0f+P350HZcJCzpYk2s8ZDd4DV44S2Ukd3
 mE1OyMR4SRyg8EBye0Nxuai7dglCWPgZs8aoRHtRt4PkHPyYwYBW0xt3PlDlJF9Py+uyE5j6rc2
 m6lxYF+1MQe2GFsM/Ni5mnsfqus4voPmKiR93+RuSDHY1d9+3waYNuDu4hotZMjw0uVd/B7DdXw
 wP/lPZPBhV5yBuvPRnkf47nxZq/Ph47vECpzsHH2xEKtgm3l74ZYdVip0UmjwvhvZoaE+STA==:
 cFEwyySrZgEBYBG3VWtxOsPKS1WkQK5tqaQq0ImRae4Cu+DXZlKOjU0gDR8r6FRrfEg96aDiIYW
 8BeQ66lL07CaYFyL4azVPNKnFMvzfV520huxZL8xwI4y0wYy+uqr9sjhn3JefN6J7GbHMwY4+Qf
 xXo0K5VIxmEvr9ZJ1z+QJ1myyQnqsu2CfxcXMhhfCFYXtomB359W4e+T3nOvIwUE85LcEIFY/kh
 ETmoX3T2yv/A24n6PAcAWZlovEQROsWJarNjr+X/spktPMEQvCx8sGIcdS3lZwEuhi9hi9/D68V
 B5oI+yH+DVl7m7VSmZ9NpUPiPNrBqKGUqkttS1RzMLhmSedRlLZfswCuB/t7ZoECuFYtuEt1ozu
 UdKfyXaXPRS1gWJNPicre4owZN2PeMdzmsoL9toyN1YU8O9kanw3AksaKRxlYm0EeDRCpQ5skUF
 cJoacph9x4y7bmON3n0+bB+lfO6leakAYZ9N/9A9G/o3cGHql9Wpoj+15F3GBMB163fw6OCSKPj
 kwaqfMaFikxQsqsSGIL0LwThT1PFI3x1WxSxKmaQM5y7sX9pH3Jjn02ZyTAeIeE+dtZf413DR65
 s9Rl8OMbxnq3ATU53p3+o7XwZiabTJZ8uKQhxBGJSPg=
Received: from fli4l.lan.fli4l (p54a1b917.dip0.t-ipconnect.de [84.161.185.23])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 33949A4C5AFC;
 Wed,  9 Dec 2026 07:38:29 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:53256)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbBJs-0000000044B-3roJ;
 Wed, 09 Dec 2026 07:38:28 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Gregory Dymarek <gregd72002@gmail.com>
Date: Wed,  9 Dec 2026 07:38:26 +0100
Message-ID: <20261209063828.203173-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/3] package/libsrtp: bump version to 2.8.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/cisco/libsrtp/releases/tag/v2.8.1
https://github.com/cisco/libsrtp/releases/tag/v2.8.3

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/7747e016b019e8496fa19650db522dfc683d6970

 package/libsrtp/libsrtp.hash | 2 +-
 package/libsrtp/libsrtp.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libsrtp/libsrtp.hash b/package/libsrtp/libsrtp.hash
index 89a5820f49..d0520937f2 100644
--- a/package/libsrtp/libsrtp.hash
+++ b/package/libsrtp/libsrtp.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  d123dcff5c56d4f1a9006f2b311ea99a85016cbf3bb24b1007885d422237db85  libsrtp-2.8.0.tar.gz
+sha256  dd658603493bfca0c66acee174c9655083a267f56f69d92a9d931300eb21b059  libsrtp-2.8.3.tar.gz
 sha256  8e19d42a1eec9561f3f347253ddf2e385c55f392f025bb0fd41b88dbf38db5ae  LICENSE
diff --git a/package/libsrtp/libsrtp.mk b/package/libsrtp/libsrtp.mk
index 076270cbf9..4f11729b54 100644
--- a/package/libsrtp/libsrtp.mk
+++ b/package/libsrtp/libsrtp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBSRTP_VERSION = 2.8.0
+LIBSRTP_VERSION = 2.8.3
 LIBSRTP_SITE = $(call github,cisco,libsrtp,v$(LIBSRTP_VERSION))
 LIBSRTP_INSTALL_STAGING = YES
 LIBSRTP_LICENSE = BSD-3-Clause
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
