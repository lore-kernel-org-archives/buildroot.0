Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9C2606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tBZC+Hl7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93B3380F77;
	Tue,  1 Dec 2026 14:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MwiOH79BeIuc; Tue,  1 Dec 2026 14:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5642280F9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134807;
	b=CnWGyjP1Tl7gVlWCE6yLzzHLMce8aOWCroFF56RM/AxqzSBMz+/2/SKa7vZM3a+VnGZ+
	 SGM/22nVnsxdLXcQcsxPWk9EsUsLyuuPd6I1X2F71nIb6h72x2zFsEaFFEtqZbNteNfOs
	 XuGqvyCUyNR+z7LzfeM52ccD6vc0lnyge1f83RwjxkduFFyG24sOtleVQWZKCKbJPYRNf
	 62FPYCF8M7iihc9O1bCikZLyXqPaadEEZmPrSYFzJFlrvHl1uSi7SDQiI2YR+1jUgl/ib
	 9tEusSlOjpj9G0kBZuErCqMcyHugVNsO1NNp9Ra5L+MohwTT1KpDAO9su2LIRQsFUsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=P6sVkgzOV9OpRA3x8QS+LxWD5QJve5VR9/V+5FbLZYE=;
	b=tDTOIJthqaDOmTKVJ1nrii2+7TYJloQbJ7DNTYcO6P9wwZgfZ971dbw+4N14AbWPoQeD
	 +Xa71BsIshyVYUgjdPEGBetEcvc3edsIq0W/jPTpbo/NBMoslVJMocvaNScJzUAz8+AYn
	 A8CYHygH0XUYhiXk7Zt0ZhbnuQU69kAKNSA2HQJOwdV3rArQo2M3TxFHVFJmsJ57epP9K
	 RupJ8JanStcnlmqNyfFFH0T5mkKyoiH4RQnYC7ZlBl/GWgNX3UayjJHbma35AvGMsld5e
	 PNeVlN5PNtXgggV1cNFrKew14aChlKYPPbWL851DW809GsUQ2dNMPAZxyPauDUFn5Ig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134807;
	bh=P6sVkgzOV9OpRA3x8QS+LxWD5QJve5VR9/V+5FbLZYE=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=tBZC+Hl7qQ9xFWm2QZWycplAd9Zxpf2m+flA6KTuEflMVNxzIo3/nKzwaGHTERJyF
	 uMmAG8pJ1JcRbx/qv5agQSAG4biIjXlUdrhJ5qHsbUop4/LKR2s9UyibggyOfb2LAN
	 2wBmrFLb6//sBdTSlvV2KbEZcbNBLnga2UY3cKTmzpIR1NrGmy+TLE9JxuyCRv/MbF
	 QI8cPzD7LOkJKRO7Z3Hr40ih63SuEN6Z1F3oLFX27EmIZdk2AxiB6TdtmtmRLbUezs
	 VUawena0MwdWAd8bd0RX/6qFjVcdCy0COiMXfYnZIdmzqJOmerJl1pS/YXB6tcflYC
	 ntZDmDKN7j8TA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5642280F9F;
	Tue,  1 Dec 2026 14:20:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 44D8B373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:20:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 30F7E607EB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:20:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCL0-jv-_LAY for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:20:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F04A6078E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3F04A6078E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:20:04 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id C020A2C82289;
 Tue, 01 Dec 2026 15:20:02 +0100 (CET)
To: buildroot@buildroot.org
Cc: Fiona Klute <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 15:19:39 +0100
Message-ID: <20261201141940.3544567-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [next] docs/manual: add section about musl systems to
 systemd integration section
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

Document the availability of the musl + systemd combination along with
the caveats and missing functionality that upstream attaches to musl
support.

Source: https://github.com/systemd/systemd/blob/v262.2/NEWS#L2770-L2784

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 docs/manual/integration-systemd.adoc | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/docs/manual/integration-systemd.adoc b/docs/manual/integration-systemd.adoc
index 44248b43ff..6033d08a81 100644
--- a/docs/manual/integration-systemd.adoc
+++ b/docs/manual/integration-systemd.adoc
@@ -25,3 +25,25 @@ To make sure that only one of the two daemons is started as system bus, the
 systemd activation files of the dbus package (+dbus.socket+ and the
 +dbus.service+ symlink in +multi-user.target.wants+) are removed when
 dbus-broker is selected.
+
+==== musl-based systems
+
+Support for building systemd with the _musl_ C library has been added in
+Buildroot 2027.02. _Musl_ support in systemd is considered incomplete,
+provided on a best-effort basis only, and upstream does not guarantee its
+continued availability.
+
+As _musl_ does not provide NSS support, at least the following
+functionality is not available on musl-based systems:
+
+* +nss-systemd+
+* +nss-resolve+
+* +DynamicUser=+
+* +systemd-homed+
+* +systemd-userdbd+
+* the foreign UID range
+* unprivileged +systemd-nspawn+
+* +systemd-nsresourced+
+
+In addition, the usual memory pressure behaviour of long-running systemd
+services has no effect on _musl_.
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
