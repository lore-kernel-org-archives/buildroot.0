Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7FC606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oTnaFwfu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5D71405A2;
	Sun, 27 Dec 2026 14:27:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4jIv8Dzpw5pJ; Sun, 27 Dec 2026 14:27:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9BC134057D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798381668;
	b=JA8ujL9WFEGp8TUvXIgdCNJ1CWbXnoRGte7WBfTXkWbECQMbHpeLToMOLM1pwGnc1n7z
	 uhGd7owqvg4/53HBBMQYOOy8rbiYb2CTPkC7t6nPa/nQrXthkPd1G23OrKgM/tkdtXewI
	 pT8cQ2bJRaqIl519IMh4OUZ4nqB6STpIGlDzAi2Qzq6VFZMdWX+aRN8XnPze5aoNKHyfA
	 64kgO2N+0Uyq1e9M3ZapUPJKynhEtXzMW5kvXNUpP1DQNg7H5ISnGFyRX7nj6vjZg9wIA
	 RguYxBTHM6irp3eqCuNLj1PYgG9BfggwkzejyB9Pyk1lYyDLHiEM0jk/geXC1VhIDHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798381668;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OGxxBMQrPtFAoTbfZ3gJLR/MJ92wK6uGJ6VUkPqpY2M=;
	b=VK8goMzc+q6eUY09wohNupT8bVAJHyMxzYIZj+WpRCypBLCQoKg848rqm7j8WGEOvC1R
	 QplcKtTAyZma0wHMvU4QTkHbVIiRx4sLws2DXOz2k2TNDzmJqaufyvc4pVrGngjTwLByi
	 U2ElQioTvAeHqbco6mNni9WAy0kX/sw/emPHeseWdt+aLJV8RwDTbvrcHheqd/+HqVP/5
	 hOAJBxmq1ArU4k4ta7FyjcVrE31/taBOuagb8G5MLdZl48XQ5XP7n8cjX5gIrVFR58rqO
	 xAscpF5cp4P7dwBly+mRfVKbjpS9HRXAVg6L6XFLU44yWHtQYh1YfkyxXh69eEsrDjA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798381668;
	bh=OGxxBMQrPtFAoTbfZ3gJLR/MJ92wK6uGJ6VUkPqpY2M=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=oTnaFwfuH7g+PlgMn6qLlToqs93ZWkwQmlItkCrfHcisiSB+UzyJOkf8bJaBYWjHW
	 rHSBwQbLL4fh2PfXRVhzdO7n3cCQAzu8soXOP8evgIwhGSs2YSjmOJAyP2lriK6cGO
	 jCVPIymkY2+AXAbThlJFWhtn7RAepNO9MSyPcTqe/NPTYzf6Ib3Owp6LIRgCwjuiCn
	 cdqMbGprVpbzdVbFOIIL2SEEgndaQP4OKwz3+7aF3xr6pxmupCsGBR8pi3HUBt6eOY
	 dxfCfAA/eMbIXCFfyavEzRww22SYUu9B4pPszOtq+elI/ovpbix9L3AOosrMzmWQQh
	 dWXXjDCRtGhzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BC134057D;
	Sun, 27 Dec 2026 14:27:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AE9093F9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9FB71807E2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_d8tivW-JhM for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 749E5807D7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 749E5807D7
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:27:44 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id DD2275FFAF;
 Sun, 27 Dec 2026 15:27:40 +0100 (CET)
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Sun, 27 Dec 2026 15:27:34 +0100
Message-ID: <20261227142734.773284-1-ju.o@free.fr>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] linux: introduce support for 7.3.x LTS
 series
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Buildroot commit [1] introduced a Kconfig support to select the
latest version of each Kernel long term maintenance version.

Upstream Linux Kernel 7.3 series were announced as such long term
maintenance in [2].

This commit adds the option to select the latest LTS 7.3
kernel version.

[1] https://gitlab.com/buildroot.org/buildroot/-/commit/5e8705263cf4592d8c02fac71803053e17d4f83b
[2] https://git.kernel.org/pub/scm/docs/kernel/website.git/commit/?id=5e27fae6ccecb8d85221c87e600e028eec755dcb

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
Note: this commit sets the latest 7.3.x version at 7.3.10 because
it is the latest version in Buildroot. At the time of this commit,
the latest upstream version is 7.3.11. This will be updated in
Buildroot at the next kernel update.
---
 linux/Config.in | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/linux/Config.in b/linux/Config.in
index a7ae0e246e..c6a351e70d 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -43,6 +43,11 @@ config BR2_LINUX_KERNEL_LATEST_VERSION
 	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_4 if BR2_KERNEL_HEADERS_AS_KERNEL
 	select BR2_LINUX_KERNEL_LATEST_SERIES
 
+config BR2_LINUX_KERNEL_LATEST_7_3
+	bool "Long term 7.3"
+	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3 if BR2_KERNEL_HEADERS_AS_KERNEL
+	select BR2_LINUX_KERNEL_LATEST_SERIES
+
 config BR2_LINUX_KERNEL_LATEST_6_18
 	bool "Long term 6.18"
 	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_6_18 if BR2_KERNEL_HEADERS_AS_KERNEL
@@ -170,6 +175,7 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 config BR2_LINUX_KERNEL_VERSION
 	string
 	default "7.4" if BR2_LINUX_KERNEL_LATEST_VERSION
+	default "7.3.10" if BR2_LINUX_KERNEL_LATEST_7_3
 	default "6.18.70" if BR2_LINUX_KERNEL_LATEST_6_18
 	default "6.12.123" if BR2_LINUX_KERNEL_LATEST_6_12
 	default "6.6.166" if BR2_LINUX_KERNEL_LATEST_6_6
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
