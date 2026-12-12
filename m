Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D4F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 16:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iB7AdGgx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6849960675;
	Sat, 12 Dec 2026 16:13:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vNd3UtJaxVGV; Sat, 12 Dec 2026 16:13:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 809D1606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797092032;
	b=Eu4P3LwgP6cZAyXJ0opJHOnHyQDjFG4jC3p6UWafsZF6hFbFGKCiXqfJw3DUOIv4wOOn
	 WxG8JUEQOhUSl3M8hsYfR0m2XRRKsvjaGya29ygQYOmdfm9zX0omyI1xX4hHhyGRiZoNB
	 +OsD1p3mH7N7F+TCeCs42bYEkBAIF7pVOHKu3AodcK8fugwTyC5fTSH8beDQ/RnTyaRaF
	 u9u1WN/QCkNBZak7jha83xpPqhfsZ7vXis4c0F2ewCqv+qBvNZGxXLkbfiGnIxsI7T3YX
	 YEBO6ZPcwQ0OmjN4UEoZDO2ylSJ9+FdJyX+EUpL2LjYVk1AGHELmTIYzqxbvQNOA8eA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797092032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fSQhlC3PAcudMHyA9KpzwsHTvAKhY3y2wcWTUCDzAwk=;
	b=PW9DxlaMaGkGhcz+HyFC0bNAcubi4cUP+2NY8iE0OKwx6TTucXJldtjyOLvrJ696acnt
	 iZv3VoojfIz7P7s9YT4p6htlOWObOBiT+SiSNVQR8+HdVhwREbnCwBcXZHwO4BG+xEDhV
	 AA40G7fOS2pmYQgYTxAtpprHfNPEU/0Bo+smI/iQ88xL2dTfSy2X5Vk+zbbZRY+VMuSPn
	 4jcjr5IXcn629CXDW2UGZVXQsWTrN4bRRpA4qU3QlNvzHrFBFwiW7N3pIfHW6aJNuL9Zk
	 KeAXgt1OX9bStzU8BS2M7TS5pRYiNdQO2120VHSnFSkFSKBML76xdjj8noC5Mo//5Qg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797092032;
	bh=fSQhlC3PAcudMHyA9KpzwsHTvAKhY3y2wcWTUCDzAwk=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=iB7AdGgxIZJ0pnkkDcTTe3Rccui5gH7WrO3SmdpDM4Kjql4SErWQgIliNRcuIxO5u
	 raJxnD0Rbr1JYLWEyXLE+JEnTDHot1Ph/LNlQN6Jwzbp+lcaS77rRRAylgmq35We7H
	 ANYPL9NAaxYYYvk7tZV26wNj2LHSFEaOR3+49aQSs7G45/L4ndRcqUp4Q4KVezWE/m
	 1tfAToQqGH5X87MA7OC307jnUTAdxdUPImQZ3gfASU96L92Jl8ks6vTZSfBzwNe0v3
	 aoKYfyWpQcRFrzYCDNrNO3w3HprzIiZqgWeH6zxCSZZEzyOzlx1TU1MuMLAx42B1wc
	 58sidTpmh/ciQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 809D1606A2;
	Sat, 12 Dec 2026 16:13:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D61625E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:13:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F2CF811DD
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:13:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tz_2TicScwnq for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 16:13:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF724811FE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EF724811FE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:13:49 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 794192C8544C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 17:13:47 +0100 (CET)
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 17:13:35 +0100
Message-ID: <20261212161336.2260154-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/tar: install rmt into /usr/libexec
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rmt is tar's remote magnetic tape server. By default it gets installed
into $(libexecdir) which ends up as /libexec/ in buildroot. (Due to us
passing --exec-prefix=/ because we want tar in /bin, not /usr/bin).

Use tar's documented configure variable to put it into the correct place
in /usr/libexec.

From tar's configure --help:
  DEFAULT_RMT_DIR
    Define full file name of the directory where to install 'rmt'.
    (default: $(libexecdir))

Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/13
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/tar/tar.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/tar/tar.mk b/package/tar/tar.mk
index ab8d0fc683..fef4f8a5f1 100644
--- a/package/tar/tar.mk
+++ b/package/tar/tar.mk
@@ -26,6 +26,7 @@ HOST_TAR_ADD_CCACHE_DEPENDENCY = NO
 # system is not Y2038 compliant. tar will support year2038 if the
 # system is compliant even with this option passed
 TAR_CONF_OPTS = \
+	DEFAULT_RMT_DIR=/usr/libexec \
 	--exec-prefix=/ \
 	--disable-year2038
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
