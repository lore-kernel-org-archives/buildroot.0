Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA46606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bHdKI6d0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=K3ciaOxV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3616B60A93;
	Tue, 22 Dec 2026 18:54:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id elAIgj3jdEGD; Tue, 22 Dec 2026 18:54:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6A36C60AD7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965675;
	b=Ek+pEBBw9F3Id7tMfRNXfYIXAkWatiCQB5CNQUgj0hd8/9fbSZCcNh/ywn1zTVi6JsnG
	 xnCVvKbfgL8SbsNALyIksXSWD/Y3XWPRVYiUOObvNkU4c3dw9O4GOffif5TmfAlUjvKGW
	 QMfbOhHpo4lr94J/WMFm9Q+OgxiWvPTwysn8pXCL8ujD6ADrErBwVOo9Ut0dOfk2H31o1
	 y0K32bODYLPVpmvTiNQRZR0Yctg0+Cs9wC/ZAGL/8q6om1K2Yut7W4aop46z7jTMGlUSW
	 n8ku7a8umIMfmVPMHmQQVO48yLGya9eESURp3HoJjhen7Iu9m86KnzCS5ePSla7lGRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965675;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=tCw+ypXiH4DvibvcKv/mb+hOA0dVlUUT/+8NO/JSX8M=;
	b=cGerV7WWNBKI2zuG03FMM10dbkw0aLQgFj4pug+MDzUEwBu8xMnTLED1I7Z30cF/jJIN
	 CUw4Vtv69qZrFImOSbcs1fwzkq8tajkKqIHnMKKt+Vwte5MCzm+CijsBVeZ2gUq8e4Ync
	 BAZVOxoCfXE7KGvMeu0YbEWQ0pEq7K8qq7E0cz3bcEjmgLiU32eMWe5tLnIlt9e7EGO2n
	 L9PUL7FQHnM3sZRRNHmrzOWbGpsIexZF5QS8k/wyNxnGViDo4z3QfLDxziSMJNWpVeKUz
	 GOJQaHs49q2t7jCScIejRiNlysLLgi+Dhrf1UO59mIwhav85BEqaC20TvR9smPbVioQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965675;
	bh=tCw+ypXiH4DvibvcKv/mb+hOA0dVlUUT/+8NO/JSX8M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bHdKI6d0yhl7cTw4WrP/hdDTgiflvMydRNCLNV3fJ8qai+w805sWqr+JQBdHEiXvp
	 vhNofti/o3jdRQQE/a7xu0UsQ6151oMNAGXnuBD5ZPr2SonEGLml1TxPh/pouu9U4O
	 UMKkHuCy5ssgS/O5oqCmotkVDRxt/hi536HvCgo26bxAv2BSSxa8fV1113p1IrEUeI
	 k6uxWF57/h2Ymbi8BFUrXzlbsZlkALAglLiAsYtAMDSomLk5TCcZnKPOdxEXuDE0Eg
	 qMMj4FMLR3VePFTOGdnD7dYcow+Ci9NmM0j7ezexNeEQd3TgtsHHh0wFN0MCiPU0js
	 oOK+CMu4xm5tA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A36C60AD7;
	Tue, 22 Dec 2026 18:54:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C13EB352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A7377401E0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XL8oZqhl9VLE for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B545C40098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=K3ciaOxV
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B545C40098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50JxQnSIW4Wdg50JxeVrj; Tue, 22 Dec 2026 19:54:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965671; bh=Chm9t3cQgXZsw0MueFWSYFUraQc5mNWqCDUwSpUZF4E=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=K3ciaOxV2JxiMzsBS3buB6IwxOEp9HnG62bAWA4cSW0vY5N/vnftGP3mE9iu92ahA
 u5cmYwF24Rf96ZmlSM/pIirPqMVGoac4Q5wBPMD7/2bOZNmYDqJtMN9CR0KxnFo0DD
 8W8Z99Qk9eCA+XyaAGyy/r+FaPitSLEw4m492Ci6my+35z1KbOQjZ8Xa4/ai/1uFd+
 7tvSBMwtobOcBJT5nBT5SrFC1qZoOI5pbq8hfYJWB0wO/ZyGhjNQLnnUS+f7CYbxyp
 4Sy8ALZA76qdiRSG73QdhDcvnJD39EpCRJaT3NhB8uJcQuQZLh2X7q3xM29aUePoNo
 r6AFFpwJJZ6HA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: sen@hastings.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:30 +0100
Message-ID: <179796563123.3605261.14950509727538194299@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260304152217.2784536-3-sen@hastings.org>
References: <20260304152217.2784536-1-sen@hastings.org>
 <20260304152217.2784536-3-sen@hastings.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE//usbOnIiPuSy/M5NQoSiZ2Wz/0wSygxudoc2w7Y5bdJZkVqQl8npQhmONru4ktEZyRUPdqRitEQwJHejCfORaUrNEI2YkE+xLzL9m+OscSQhhtXBb
 Icm3Wu6ZsRNAGyZv1II5IkJ/OxqIse7uDNxaNgvnE8EwyU63Qv+DMiFx1VITPJYv6Krz+M+R/MvUHnpeQZHNUVFlTlC4EMnpN6hMpIDdDGne6Y44JgJDLmo0
 TX+DKEZE5Rli+JNuK40YyQ==
Subject: Re: [Buildroot] [PATCH 2/2] package/mediamtx: add mediamtx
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sen,

> +	select BR2_HOST_PACKAGE_HLS_JS

This symbol does not match BR2_PACKAGE_HOST_HLS_JS in the companion
patch. I would drop the select, keep the host-hls_js make dependency and
add depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS.

> +MEDIAMTX_VERSION = 1.16.3

I built this with the companion hls_js recipe on ARMv7 glibc. The build
stopped here.

internal/staticsources/rpicamera/camera_arm32_.go:9:12: pattern
mtxrpicam_32/*: no matching files found

Could you provide the files required by go:embed with hashes, or disable
this backend when they are unavailable? Please check arm64 too.

> +define MEDIAMTX_CONFIGURE_CMDS
> +	cp $(BUILD_DIR)/host-hls_js-$(HLS_JS_VERSION)/hls.min.js $(@D)/internal/servers/hls
> +	echo "v$(MEDIAMTX_VERSION)" >> $(@D)/internal/core/VERSION

Please have host-hls_js install the JavaScript under $(HOST_DIR)/share
and copy it from there. Reading another build directory breaks when only
its installed files are available. Also, use > for VERSION so
reconfiguring does not append another line.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
