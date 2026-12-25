Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E16A606A321
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=anfeMzdq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fmHb8y7V
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19DA580E61;
	Fri, 25 Dec 2026 11:24:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7GVpuLI7aXUr; Fri, 25 Dec 2026 11:24:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4F99080DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798197876;
	b=POBa8pmrEr4+y2bNmEPCizODQFVZoMOZdaMnBiGmhPrc15zmhiY7oU0i65NXJOvop8Xz
	 1gHR9o1Pphfh1BF2jgaa9phYZoVS7V8aHExg7DxEDd65pOmARzGLrNlCTNWpvvIe6wd1V
	 GmdWGCiWU+sTRAIAyCXHa2mx12IBpP+5tUKRlG2Uo7fTy8T1TRR0h2n60vfnE8/TE5cKU
	 rGwj+SZApZrh5AkX2RftQbL4WQCzl5PL272MWnXpUht2Hmu+gkCTCC0D7ubDL7Lp0se0Z
	 ihABd2Y4zL64MYipnHjR2V2Toq2zP5bQVrfa+xIoKT+8uB5OB/UudWQS/Bys123oHUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798197876;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cLJEXCqrksnrMEtS6us1z5s2IMYpWp9wndp1CkGpnEg=;
	b=aXuShKENuPznFUDSv/kuil3WRlIT6fUlUU6a9qln32QEfEiCOzJ5Kk0UH3ZkzO1UhPzm
	 WrLFWnqBui3d6r7ua8YAX9apMF2Ex1oBh9yNcnI5FIOyvQZDs0SDvFRTxFl3J7keD8JyM
	 wWguAqC9rYwE4QevVGQUCUQn+4hPFp8sB9EmZ4F8K1C77MJqh0nreW2bExp3yUw4Kh65L
	 W1n8CHKRoOM5/yuD9GStE4LGHFU9p3HnjdrLmjgI2zIh/EnEjxkpz4mb/iyyHWts7NWC8
	 ZONs+gkKdK39qubIP0HnirnEufoiFLTibtMtgIVC8oRa+Ozm2FfzRHU+0XOXkDx31mw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798197876;
	bh=cLJEXCqrksnrMEtS6us1z5s2IMYpWp9wndp1CkGpnEg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=anfeMzdqlOejGzVLLUVXh7sADbenVz2mXBQ6Vo15pCtDZR+m4N+/UeekHcwTke/qm
	 9ELA+GFzB+vtR2pyFaTL0xQ9aoE5cqFy8OngqEs9HkqhsN31086U9V87ZZSWCWrWJ7
	 N1JxxEqFQYKqq/5qm/yamohPvFKcNa/XXaCL3lVjPpF7yShuMQ1Xo5Liqnyvit9bfU
	 GOE0hM1dtpBc9is28rqpHL0gkFvzGCOP+5QIzvfE75vZnDENIjWuOQ58VQlfqjsrXb
	 2MnuamuTVY3T35jewqsirG1wPu/BHFmSvZ7fE9EJwS88q9ulVsk2gSz0Tpear3ynfG
	 0qYZY8p2yQQfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F99080DCA;
	Fri, 25 Dec 2026 11:24:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CD0D93A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:24:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B342060644
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:24:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RUwAMNcTGWQn for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:24:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D85926063E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=fmHb8y7V
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D85926063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:24:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h3PQxpaEqLOpzh3PQxqJFu; Fri, 25 Dec 2026 12:24:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798197868; bh=XLXaXm8sAuX297dj1CLW6959Q+BMoLyvXlZqiqQZzrc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fmHb8y7VMCuAeuy3piFELWb/hEce4JyZn2ZhSFIuOOpCdoztKPYEc0UDAxN89ObYT
 pJEFRnYgBCxZVo7xwFrGq9uo7nT3oZ8WlI1FXfawokqMTpKqIn8nUG9lmg4dyzw9hW
 SumUVGFk5iBlkWAPgPpxtYzuPGwEOSYScx2g0BMQf9k8jg1SoXmhjZfSPTDB/nz/2m
 WXrX4D8qzygupuglMCluV9jIXh/2ad02dlIML/wfT87QZ9ti78d46d7umghU9Vvh98
 Sq6g+6juLuFID0IBj2RdSSpprjjakGo2y+k2tysan0Sa2rOwakg19kgGiG/q+rt47S
 qJ+/G/ET8xHXQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 25 Dec 2026 12:24:28 +0100
Message-ID: <179819786831.2754058.4034057184016698419@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFqGkyMnNTBy+LWV1zYkddTYamTb4QveCmFIwOW+XAIGEtO9LxF5ILZgGAOIZOlZ/0e0sIp4QHyliCO09XhXb8pBPmYpi2rIsn6keJC3x1kxMZVN86cq
 w+NkCw3a+DvQea+9HJ/d3tlClP5rcUBi6i/a2ocfr+wA64NGngzDLLpiFFECeAysytBQBtCq5+2ZPcL5N5ipXAgDI9QaZvV7L9JSaz0Nm4z/DHkTnwTF99Ws
 fviiG+/54lNKdFbL/DzakSPMV4kMZf9VVO9ouN83CE4=
Subject: [Buildroot] [PATCH] package/libjcat: pass TARGET_LDFLAGS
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LIBJCAT_LDFLAGS overrides the default TARGET_LDFLAGS, so -static is not
passed in static builds. jcat-tool is then dynamically linked, and it
can't run because there is no dynamic loader on the target.

Fixes: 359b3228e246 ("package/libjcat: fix linking, add missing intl library")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libjcat/libjcat.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/libjcat/libjcat.mk b/package/libjcat/libjcat.mk
index 4a7f304c2a..30e3cee0ec 100644
--- a/package/libjcat/libjcat.mk
+++ b/package/libjcat/libjcat.mk
@@ -12,7 +12,7 @@ LIBJCAT_LICENSE_FILES = LICENSE
 LIBJCAT_INSTALL_STAGING = YES
 LIBJCAT_DEPENDENCIES = host-pkgconf json-glib libglib2 $(TARGET_NLS_DEPENDENCIES)
 
-LIBJCAT_LDFLAGS = $(TARGET_NLS_LIBS)
+LIBJCAT_LDFLAGS = $(TARGET_LDFLAGS) $(TARGET_NLS_LIBS)
 
 LIBJCAT_CONF_OPTS = \
 	-Dgtkdoc=false \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
