Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98EC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 12:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rLb2q8GL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6083A81FB6;
	Thu, 10 Dec 2026 12:43:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQy51uhfln-o; Thu, 10 Dec 2026 12:43:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9A8A81FA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796906622;
	b=m/Q2/MqlUG8FA1ArVx+rdeUAJSxBt497Xz3pvwmYV/nkicFHhyWg3GvInaaNeWMUWwS0
	 Z6wqYllU1JVf94r0ympRlM9RolSQEWoAytwbPBtAG40H/Yo/d9WX56Y1KFFQQMGhtovrv
	 G9z6E8e2XXDYLX/IJl8k3PqRlK/f0hoexgyK+zgzTHIOHZRWbwdSOa+lhgDvW/9MUVOSi
	 VA+fnW3GHzmE6KwEbrzzAswIG6KLPfefpbEObgQYoPGGAffT66RB+JezMtB9kIZVweps/
	 PHLhaN8DeHHj5dVtAEs0gQseP+wsAttY1VmRpkTBPw1HIimVZD4c4kAA0yj01EiL9Ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=f3pVVkQ0eio1MTSrSeJgDduJM5GtNqbxSryYN5lzVU8=;
	b=o3utJ1DObBEKSzMlYe4+JSvtC6kvrN817ljsc3KfYqN72MlPfjmtfA/Pm4wd7F+sCaGI
	 Dks5u+F5JGNvNKce07Viv4UaBopTdiWBSks7t0PaAhA7jUYAplcaeMcsHeWI4VOo5czIC
	 QZYx6qsFuHVpNquZMbWHMh6mmKO+DvofcDgA8aqTEvnNI8c8gyk4R8QOS8pu6Z0KCy7TU
	 7hhCcqRE++pXnfbmKzYS4LqATYFuFUES+xdNbNq9V+ZUb45SWDM7g5+BjKviQ5sBaXJSu
	 n4+tqtnDQ3m9vEIscFqPOovG4Zz0sXiHkDOw3IcJYwwHlqJHGzqL+8ScDNO0FekPmUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796906622;
	bh=f3pVVkQ0eio1MTSrSeJgDduJM5GtNqbxSryYN5lzVU8=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=rLb2q8GLaka+zbX1AfPhMiF3MK/AE1At4ZkfwzUnKJME4WxDglRX36n+HG4PxsJ8s
	 dQj6M5P1yTd4CrtgMf9sQYAfJqngcfHK8Czl/drCl41Y+IzMJ9dmSBTkM04sYOUDQD
	 erlurRr6y7DxGwtKZdru6ok2kihDDOXyxxmPxqMW6HdrgpG5Vx7IKtPmEq1ih2vX5j
	 UZpIVpWPy2uF1+vsQ2JVLH0w8Z+UzY8Vin1MC2Jb3MDInl+YY6fQgaAQUWsXMhh+9N
	 MC94wcKdvW8M9HSwOqDFXtWLwPo2UQmrexit8wnkokBBV/zXAmRtacomWvrvGPZw3M
	 4m3iOnfK8KJ+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9A8A81FA9;
	Thu, 10 Dec 2026 12:43:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2991276E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:43:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1ABA640522
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:43:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4BX7On8T347E for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 12:43:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1DF140B97
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B1DF140B97
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:43:38 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796906617; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:A9003AYLL84MXPLMsI1CCrlv8iKj
 thuB+oOkJyOPPZ1oa7qLVlCkFQgk5+NA85o/E3QlHi+diZg9jRLvdCbyBXkyuSZgnc7yD+wjk7H
 3E4DdMOXN507pL5poVaHocvKnvUnK4D1ybAw0U3+rt8ZuLyY6p4cK7k4Pk0VYonk/fdcRVYnrkd
 5ls0Dq+UYh+tjeXQDWyyErb3w0K3goCvRdB0NG6sl6VXR21Zd6E31g2VM7TedbMqOYqIF21Wgek
 5vudr2kYyCLjHJG0LH7sVJdiaXdxeyKaL8uJuKfPkR3IHgsCaTvLcHYPvoILibyRbzRbZG2Zkqe
 VWLKA3KWHZ1M+A==;
Message-Instance: m=1; h=sha256: tOExNMQl6mew+BbTZ8xQIlXJM5gc0TuKKj/ZoPiOcwg=:
 CMhZ3CJ4HJMXs3dUboeQheaMGzeA3PllYF5xBu5Tr2o=, sha512:
 0wfeWgRT3Hs0XhwTMXbjMbYM3a09uJRQIMTgXQYfnL4+9To9PZO5vod1waelbfCHv9gH0bgrwwpsaOxwghkG3A==:
 4uIYW1Gdv0HIukHFYayRlwFtQuGDOmC8T79AcEOAaElvBj7si0EZB4coSgm15guTm6lx6C/EGmGFxvcsBuB4KA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MuUnA-1yRoPS3CVe-013zVt; Thu, 10
 Dec 2026 13:43:36 +0100
To: buildroot@buildroot.org
Cc: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Thu, 10 Dec 2026 13:43:18 +0100
Message-ID: <20261210124318.263054-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:TcGz7dnNZku1Eey6c92WjV4oal+++215Mz747q/eXai+WC/s0Iv
 YjjubY1CnA3iiAS/l54HPGOt/VuvXCHAzJ/ZQ+6UeOeI7Nvoogovs4krOBt4OGOMAAzrWnU
 h4/hpesjQdeqbHYTrXH3Xr9Ld1womMswmcoMMulzt35mFqzcINX/WssNOpyjvSVrMY2ZYU4
 OreTBwPbov9FJlUVbiOig==
UI-OutboundReport: notjunk:1;M01:P0:2o/jUY5XahI=;gAlMSn2OIERRIgIFx9CoBmldj9q
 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
Subject: [Buildroot] [PATCH 1/1] package/uboot-tools: run U-Boot
 scripts/get_default_envs.sh in build dir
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

get_default_envs.sh writes a temporary file copy_common.o (name set in
ENV_OBJ_FILE_COPY within the script) within its working
directory. That working directory was the Buildroot source directory,
which should not need to be writable when doing an out-of-tree build
(with O=<dir>), and would fail with a sandbox that made it read-only.

Change to the package build directory before running
get_default_envs.sh to fix the problem.

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
 package/uboot-tools/uboot-tools.mk | 1 +
 1 file changed, 1 insertion(+)
diff --git a/package/uboot-tools/uboot-tools.mk b/package/uboot-tools/uboot-tools.mk
index e161ee2131..367cb35ed9 100644
--- a/package/uboot-tools/uboot-tools.mk
+++ b/package/uboot-tools/uboot-tools.mk
@@ -177,6 +177,7 @@ HOST_UBOOT_TOOLS_DEPENDENCIES += uboot
 ifeq ($(UBOOT_TOOLS_GENERATE_ENV_FILE),)
 UBOOT_TOOLS_GENERATE_ENV_FILE = $(@D)/boot-env-defaults.txt
 define HOST_UBOOT_TOOLS_GENERATE_ENV_DEFAULTS
+	cd $(@D); \
 	CROSS_COMPILE="$(TARGET_CROSS)" \
 		$(UBOOT_SRCDIR)/scripts/get_default_envs.sh \
 		$(UBOOT_SRCDIR) \
-- 
2.55.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
