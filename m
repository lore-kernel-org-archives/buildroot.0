Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B33F606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HG2oHWTi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByJnY3k6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56CC880CA2;
	Tue,  1 Dec 2026 14:14:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XAlnrzSiIOoA; Tue,  1 Dec 2026 14:14:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 92E5980CA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134446;
	b=OhQ9yu5V0vsJG6hx69pb4EthrJg3KltQdvVQgvdLqc13CpDur5+J8ml6joGUeT2es4RF
	 aAsVltRzG/+XmNPQ51zOKLHnW0BSpkFIcbAqoSsTAcOsw7iCeTg9llCVdWdIAksBMzodA
	 QNT1myMFk7tvIQIpekhkyrH0XUVrp84Zt1IwB/KVXzP6X8Tf+7iWTxNHNiu7W951lBKVS
	 ZO5e14FbtUSpeITtXKHYuGmGxHcRoIvsC3PB1OZbgZWC2zfK+mzR4dD3TTTRUNyBb3PxK
	 efypDPs8Hp1/o0/7C988aZ8yUWJrU5zKkv5ohunhCKVlDMSGHwaqfuxLJ2UDaRGu3UA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KmvH7i6FtcBiBCBt0xjxkHnVuJ+v2IXcbFY/7xZd/Kk=;
	b=XbsW4jUbWXvy6rWKFHAscmYryfqBiGOVeW8qcaKrwLa0ODcYbuJgDAJCeCTSNAd+/Q1y
	 WQ/ihFzZ3wRux8EyE5aQc2b+yAg0Z0zHMEW4vXL9Qj/i8kQfFWdDIWv0QKjDrQUNhFpIH
	 gG1qxjccRhO1LTry2NuWcq7epcCKYkJgSK6rXWGYERNJA+Bhkv4kWdBOPUGwL8PE5VYNT
	 tnTVBnVkj3mNyevhCpMBi6FoywPydiM/Tff9uHXG5/0N5DUjKfFw1oTuTPRiab3s83gHU
	 3WseYVCFXidm7FhsKpacZjn3aN55939c60uB+bZL7EWpd4cFZwbDNZH3hrzYERZotLg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByJnY3k6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134446;
	bh=KmvH7i6FtcBiBCBt0xjxkHnVuJ+v2IXcbFY/7xZd/Kk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HG2oHWTi4fxasyT01d4roILrP5EJ1OSSDqIrOA4NQo7/0ymh5BhmCoS+zUCgVugDQ
	 2xl4LlGoq1do1LhyrxEGs+by9aJtiCZEdsk98Kmlkrvixwno6k8hCnEhd66cjiF26s
	 skBTpLQ2VcNinkj9s0pMKXLVbtFuzlF1oPdfmq0OlCC/47XEdikZiAD17yGFmJjDN6
	 tRmSNHhXoQo8fd3tZYjqCIPTXiLZqDS2XSaj4l+7RNpjK+9xFNmdHBYl5n+g9qFhVo
	 oQsA2CY+ErDaMzVZiVaMFelrpRYmH8J9o4kUWqJ8uqqTlyNc/yw0QjJexWvvNkdJLV
	 v1PADubzrH9Tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92E5980CA6;
	Tue,  1 Dec 2026 14:14:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 78E82325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6471C80CA2
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FeH_GD9rf0hj for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:14:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 705B980C5D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::233; helo=mail-lj1-x233.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ByJnY3k6
Received: from mail-lj1-x233.google.com (mail-lj1-x233.google.com
 [IPv6:2a00:1450:4864:20::233])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 705B980C5D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:02 +0000 (UTC)
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-3ae5ab4fcdcso88180571fa.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134441; x=1796739241; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rHdGJEabUfU4Y1pP9jK1fgLroYdyJ6pc/FeJGdPhgeA=;
 b=ByJnY3k6i1yHHOTpdsCMBdB8ybjV3yn5kk4c5mzym6YvVWXb8ZHxB6XwUYFVjPaxh7
 +/x4dqWa8i5rt5M++q+jYLsv2qGhUBANALdmXPeIEFlvkSKz0WBeju8sJ2fxEYqxQjvS
 dkXvLuc/uTfOD0gCvipj2qdb9xN0f1RAN93BM7sT/kvK5th6R72jSSvYAV0qupNfIPsn
 Enrks5dUUdJBUlUozNWABHe85cG9NguZMZ1rJGXUuB105703/pN4FEVQObM1VWBYCxOa
 MHxxlq8Y7Qdtg5ssHGdIhLKKNxKq3aiGI+0je0QPLQ/jsmoiX6Ut2by4CviHNOXMrU/O
 aYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134441; x=1796739241;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rHdGJEabUfU4Y1pP9jK1fgLroYdyJ6pc/FeJGdPhgeA=;
 b=yGEnZ8bl7j6K6+pCzLqa88bowo+aAYP9qP9Ge2QgDm0udHj16bUUyRaqn0T/rbSwAC
 Je66EI6l6FxtLMhctvsGdEVwL9F0PRo5kMCXhLFbCgNxUVhL3eNDkpyFzVefUSCET4Gl
 5iBAZcj+BhPeOxj83pOJqE5EiD17M3SCM4vRV8swvUIoDkAvzzcfW6QqoWA3oKWRl/tl
 9C3kMwQMJrh9manJT8bJPDhPAig1x+rgFi3GDDYJ31B8adVt5nW88340pI2F0O0uI33S
 ZSudkRFa+oq3CJhn7mO0MqTnsOxfCbsHPetJBT7vzsKSEz9dfzo5js1Lcu3nQsuuUASV
 o1wg==
X-Gm-Message-State: APuU4Z/iLut9XtGTzheif5w/l8m2XVQzVSDYcS0dX6Dkb+Sbd3z7sA/Y
 nhyFpaj85GRdpn9/SRKW8o1QmFF71m7kllj7ksT1zi5PvR+XkyhDkmttX3dztQ==
X-Gm-Gg: AZFdTZe/wIrxcw7DGKSMmimgR0Abb36Tg83audY7aPiyKCrTwlEYcShPRtc2sj2J7j/
 Y3cRke0Jh5GDhsVfbrpuWEFYL5fC6SNIjosAurjlkcN4rORHTam7U6gWNmmewPmRHFrE+/svyVQ
 WpeIGu8ClZeSUgezmS19E7Cpwut+grTojWi9a1Bk/7pTvRmkadxErQ4BeRjggKcpA+P8Y/9GT57
 z1HBjYejUPaz0FXzoF0LvopEnxY+8EO3S9zBDoHt1heBngqLa/xB0f7J87KBzNq5aDBNrT0/gon
 twESrKS0ZRi/C0fPqufIEvBgdYj7BfS2oZGUVGzR/lqIFVboIqPABHaVkxA6UeUTwRBSy75zZ6s
 yC3Zp4NIEeQzirYZDudq6mZX5VXVff+sWazF5jp4+hr0ujGNrTVBvHnKhcEiE9DLbEjPI1RT6WU
 tMk+6BwXa0e8wB/kp+7Bfbfa0X35FGWP7iy2/jPvhx0RgJt12JM19T++Gd/b+uplYVPKxAaD4ed
 BOpdT4/DP2RtYuoGIhWN6rpoasStnPyNfYMNw4Ioyf1ikzEeSQxVWa/baSW156G5OOa1frmBcyg
 dK4yeATjq8Q+o1M5GssOTi0U7jU1S8oFzckjlQtCZ7HcuMNKjIPKkGPaUXtsjCbMjkbDj3qsypM
 gNVwI3M3t3DsLg3P5Qt6+QVIx/ET8Bymboq2TUazaJ4WHbAYej8E85hBICOjvUuMYFtbTkZvSAb
 XuDAEGV+aZAmozLWOzh8ZWgKd0aldsCtqYpfY7fUb2pksaPbsNGVPMuhvsbWl89ae9dS1F
X-Received: by 2002:a05:6512:3345:b0:5c1:57cd:51c with SMTP id
 2adb3069b0e04-5c1bc7fe5b6mr10297514e87.40.1796134440690; 
 Tue, 01 Dec 2026 06:14:00 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd017803sm8833069e87.38.2026.12.01.06.13.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:14:00 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:13:36 +0100
Message-ID: <20261201141345.546588-6-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141345.546588-1-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 5/7] package/qt6/qt6opcua: add host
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Fixes: 7d9ada3c7cd8fb30fa1f98fb464421bce7d082eb ("package/qt6/qt6opcua: new package")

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
