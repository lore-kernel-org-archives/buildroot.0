Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F917606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PUOl9dRQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYGyqwJ5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB02D608F0;
	Tue,  1 Dec 2026 13:07:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1NRhHXybkM1M; Tue,  1 Dec 2026 13:07:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C1DBE60A35
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130467;
	b=HtEf+Ucu+okDGG1mXr8kNIA9PjlvBQFR3U66ZX0/UqfllgJlEeNKVPVf/LVDVlHOFi+3
	 s3y0EcOiwFbsxalumbgNKHKFH/gCTDVTpQkRBCNG3nUSZ8118U9w1puEG5yNv9QHi/uom
	 anbCVEETUJoFqABaC8VilYGXxPTRaL+V37D58HHxGrE4foa3EaTKUkedVtbZrI7cqYh6p
	 18dTgCVYfGk+FuY/0E4XsgFr4noDMK/eCnZbZfq88PfJUPntRrseP11VPhP+jvLZ0vEpT
	 JpwzJTcEKSQfAYiB9y1zdIvexy1zLMw/33VZqqzwGhGl/7jffIkD7ImLBvtmFogs54w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EPN5qb1LY7FvrYfVY8+1/9PKq3NllbUebN9PywtIEHM=;
	b=L7xSF0BJR+Ylg2tKtIgqDxYyxyRdSJL1Pb+3VTuowNKWIPJMivb0dfeaUeiq08ZxtYR3
	 S58dzQuNzNba9g7PWLv6H27UGWfS6uWkM1EE9jaoSCArVOFgHuXaCtNaOn7JcmBoCmgJW
	 lOKWKVJBX3+X2X9voNr+Ldw+itqGiMWoEQ28G6dtrGsTQZucRZzFml/BdJ+3gYF+HmOml
	 LA33lUiUNDqBFDMNYiQDqthnhjbA9kNCO96RymGeV3aLG5VkNNNyt7Ev73CEpggemx9Nn
	 bSv/rycTmkHqZkszJ+UUEZcqmRsSbBinBrCi8gvXF2wfgK001a0ADoUPn4xDunVIiqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130467;
	bh=EPN5qb1LY7FvrYfVY8+1/9PKq3NllbUebN9PywtIEHM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PUOl9dRQXyv+TUAKF0ZqOOmGhumuzTH+Ohk2P+cUpbqPaOa8KzUrwzVAiKImbrzSe
	 U5s44Meg0wUZ+EQf6xZLvr22HP1cRu+6bb6sQK2GOH9O8phCAEJLgp6WbHpkIM6nrJ
	 NjqrWJwzuWSs7U1MqW3dUgZcUBII1u7Ycx7lxLQCHjj1T5XIwBjwjakjDfl7T8f1yh
	 oBK3EAZwaPpPjMR65wKM/3PI6+re/FmjG0+N1USXlW4Kx7j2kbwYeiZn0RswbxKI0T
	 bXQ6wVn4TdMdNCU+AqhjTMMhky+NFvNv/Zokb033aHX/4hBu8IqwLoYatd7TtlE90L
	 rjqRAhighx18Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1DBE60A35;
	Tue,  1 Dec 2026 13:07:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DF46E373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D146A81016
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c6utmqUFfhXT for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFCED80F9F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::136; helo=mail-lf1-x136.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tYGyqwJ5
Received: from mail-lf1-x136.google.com (mail-lf1-x136.google.com
 [IPv6:2a00:1450:4864:20::136])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CFCED80F9F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:42 +0000 (UTC)
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5c26207ee6eso6202710e87.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130460; x=1796735260; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iOwLumCYcXiDnv+Mkps9zjikx4Q62b/jQYowTIraAI4=;
 b=tYGyqwJ592XWQ1h3HZBcaza4DTB9YOWPlyT7wGq9oz3ujg0EFTxvYwKrv670dMLV3f
 +XTa4eGyDYLQrQfrGbGVcxvuXWWzHfnz5ggbcyooYzAZrnrAjCdeMyU+SFaptrUyFizw
 ooICPdsEhCrd7tUve29kFDhInyb4fUA65raHaNleWp3y1T+ofKIoZ6HJ0sdF+SPGdDCU
 I3IowCQXkqf8sCNCO6N0MonbtF/3Po28m0dnqApgk5hHVIIfAlIkV8SFSxzt+45zJQGI
 Gb/rEAsSnMhZoGyaf3cYpkYMYaJloqAIGd06l2ZuaH/AqqSsNoaYxbCYKC/UopAQ4EiZ
 vNOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130460; x=1796735260;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iOwLumCYcXiDnv+Mkps9zjikx4Q62b/jQYowTIraAI4=;
 b=t80Ryo6YUaJ2dWZ0R5Zkw8vj2BkYBT8vBlkBX/Q84BLpKykPVDpN6jnJh8Obj1cnDy
 jmDjDxRmD2sEzrJ/6qhfVW+lsUL6N2v00KvLFQ17YYr/WaLNhfBz9u42rgJRqJdR/uo3
 CoTM6L8zw8BvHd1XWXWa4BK9xySlMZr3o1vVQAPO6qhsXYN4TKJTq4ddvHqgBdbn9H/y
 7VbovkkVJg6vCVoRDsO2SduF2CMzfrnftEMIY/bMf6yar3ojF0Kg7CucrvcmASWDv4se
 4xRFjiymAEDgJrvhPfVpXOu4A17vKMnsk1NeUGhpjTOGm1BPA91q0xnbtrSC6R/VxgHN
 qijQ==
X-Gm-Message-State: APuU4Z+HFQXQA+Y8XQYX4zwitAcRGINRJpAdnnMHcKdzr+TAGSOQac9g
 FjZtCYhyC6bNqsZtg5zhoPy4vO9td8qvL/dmbC3/RfyFW0EMFZXhU1IlouIPug==
X-Gm-Gg: AZFdTZdiciINwNx48Y6fIZugr//h9k/fxi81I9nHQpeK1NNujEcNAJv5IB4PpbzwKsF
 rFJWEHEBR76OMoHuM3dhRRgAJiN01SX+GSEIWehdWzLZQnjQCQ1WcsvJsGj87StSdvzwvsPZhv4
 4087jCtft/95Vqr/dY+E2G//CrEu+i+k2jsaQlv7RDSumK+j5OocAeV6C8sLturNi7gCbbZ6nqS
 MK6kWAdCvQg03PljciCGl0ZudvBuuM2ylueXo5KJKMlIek2Wp0054mZlDb6e/Z0fJLy0ejketXM
 FGTZLbB6b+F+9XjsW7HeylJ7Jj734CUMmFil7kAVXnzum5BGvS5S8yIRImli2bb5eAUg7EmOZCE
 zFwBGHQOsnbuGYOEihMAe8JUPoZTioaFBS7zgCWEgl1DCtnnfPkPC2OYUqzT2hMFzdru4+S9RM4
 Fk7CvLRr4/94MLjfM9iYJCBqoVBVNpQOnlcArR48ifS6+ie7V1X2eWglf5aRYsG5ZFmXTA4jGle
 0U7ZifoMOc4UgBrh46P5P6WtQQzlz74RSqoLPm0OSrekB5luOOCbM8pKLRQPq4ciTVEyja7YcbP
 xr9Ptd6PdukfgweHT2NjNbZokZtHEOPaR7xYpJl1K+sXNPYFDgcmC1aYXPwkdIdsZegnnWtzrxH
 q/0eAAb+aqzCLi/P90igbtrW2wZblSGf7ENEItElUOELa6G8765jLN2RXmB6FjLS6IOQXbszHU4
 +Q0D0MbPNEPhIDtWOHOn6jUxqdHdPalEtweuyNSGwomlBuXTk=
X-Received: by 2002:a05:6512:ba5:b0:5c3:3b76:332 with SMTP id
 2adb3069b0e04-5c33b760702mr5131805e87.37.1796130460393; 
 Tue, 01 Dec 2026 05:07:40 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:39 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:16 +0100
Message-ID: <20261201130725.346386-7-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201130725.346386-1-roykollensvendsen@gmail.com>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 6/8] package/qt6/qt6opcua: add host
 dependencies
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The host variant of qt6opcua has no declared dependencies, so
host-qt6base is not built first and the configure falls back to the
system Qt installation (if any), failing with a version mismatch:

  Could not find a configuration file for package "Qt6" that is
  compatible with requested version "6.12.1".
  The following configuration files were considered but not accepted:
    /usr/lib/cmake/Qt6/Qt6Config.cmake, version: 6.11.2

Declare the host dependency, like the other qt6 packages do.

The host build has been broken since the package was added (7d9ada3c7c).
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6opcua/qt6opcua.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/qt6/qt6opcua/qt6opcua.mk b/package/qt6/qt6opcua/qt6opcua.mk
index 28771ba8a5..714e50c0b6 100644
--- a/package/qt6/qt6opcua/qt6opcua.mk
+++ b/package/qt6/qt6opcua/qt6opcua.mk
@@ -36,5 +36,8 @@ ifeq ($(BR2_PACKAGE_OPENSSL),y)
 QT6OPCUA_DEPENDENCIES += openssl
 endif
 
+HOST_QT6OPCUA_DEPENDENCIES = \
+	host-qt6base
+
 $(eval $(cmake-package))
 $(eval $(host-cmake-package))
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
