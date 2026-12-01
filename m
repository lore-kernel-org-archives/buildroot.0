Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534C8606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 07:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rKE7ylpO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9tR62U0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1969540797;
	Tue,  1 Dec 2026 07:40:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yovwo1gSTuEE; Tue,  1 Dec 2026 07:40:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5317E4074E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796110825;
	b=bUK0axmjPPyGtfvqHBi3cNkgz7aWtV/9VQahaFpBAh7asmirxlcGYREjkbqJ3VP9Q7wE
	 reT8tiFNskskDo+Oh9gZe0Pv2+5Ffs8sYRCOmaxnIBd6yZrK8lEUxusVJ0cG/FN9VWzLq
	 /UAydUgnyj7rFdc6ZColTz6+d8FiNJQ0y7cOHk/dKqvKG2A4/xLDfEOSSmHtqPQ8fRWRQ
	 tO5nKaxh+XCE+uT8m1dt/vtm5ZBBLnO//q2XRpyikWqgaM+Gm/aTJZy8AGGttJ4CSpZWW
	 QfjPPZjkR5WLnh4G7iMeyH19SO2C8gHdSTv11fViLE65oIO+597PNAEjiWJMlHvOvjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796110825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=rfdPGsFhGc7x2NrKNT/B8U4WCny35HuiOsm0+MqYxcY=;
	b=W5jI4tYUIhh6u412mWgP34RYecW0b5/QEAHZdNotRqzbxFu34SJHEMpvS0/cvS8WkI11
	 HH+Axezekp67OZn2go5qhVwQsKDyYc9388lwbr6cp8/tevi8TRHZQiSv8mc0QN7Q/c4KB
	 hQDMPcvEC64vvnZSVNmkOfMMFk1GEZ8E3hGKh9srI4EidPUvV3/iBDPzL1Cyek3B8LMDI
	 HKVLWzq4HkL6cJy1txswqM1qviGhww2TlWqUzTqN83SWh8TpYz34yA9dtpKdPPwqeGBwz
	 YiRZQweHi1RwkPr3QS0g91HQgiVvRuS0+1sUjmp5A9d9IqZaPhiQXLMlzm+SCZKukpA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796110825;
	bh=rfdPGsFhGc7x2NrKNT/B8U4WCny35HuiOsm0+MqYxcY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=rKE7ylpOcu+bGdDmLsCLu79q9IyUx+dQmifvQNMww93Cbk3ifCzG12m04Pi3L1KJ8
	 niux4+QFqTZhjYxAfbq4i4rFdPwICt/O35t9IxQSPqVEV2O+cU7QNq4K5QILX5CJ3A
	 Hm+sFQOwF6vsdiGo5FwRVROYb3BN9xFsVX31hZST7AmnBdKe3k7DgmWdUu26V8CR0+
	 xq+uhwEqJoSpCcxuu9iXYfffk12yiFq6kb3k24bv49XHhj1+8EsgYojWVCh4FgCtyW
	 nIte56fL9C3bc1Q1MF87dFHA84AG3fqAhMLJlkY1KsL1/XnUNRwQs+fHkx14g5Cbnj
	 Z8Va2S5JEKcGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5317E4074E;
	Tue,  1 Dec 2026 07:40:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CDF12373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C841460826
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LBQWV9aKmJoT for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 07:40:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D465C607FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s9tR62U0
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D465C607FA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:22 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5bfa65c8617so3316169e87.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796110820; x=1796715620; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kuybnNsaEQTQvBmfKghhkzMZ/gBXBwr0TJ3PRq0mXLw=;
 b=s9tR62U0gKmIMNNeLvN2SgWyue7xTHH95aEJ8J1ZTK4oTjX4SEUOhCRknWw1LKzEug
 pmiaJyh6OdY9S7SLIWXVHfTbbb/vmYU8NkvnLr6E800ywgPZ7y9nHkNX5+1NIZkqaoMw
 t6lXic9NLu4rYnSj8UdvQaSWes0dmdW/DU7/EWx1GOStkWHPfQNDWjwK1u4z6uz/VU07
 3DLwMAlEHB2xF44ZU5AoxUBO9yRNNts+YUfgYlgOsYgLJSIlWU8JlIytSHc+zjPZql3Z
 OHN3QcIwDl15hgNULGYyUVni11uqVF4bsmZIKoPBzzS6O8NkmlQ13I4z3kDYWhRVb3vq
 Yr3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796110820; x=1796715620;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kuybnNsaEQTQvBmfKghhkzMZ/gBXBwr0TJ3PRq0mXLw=;
 b=YByrs1UlDNmAHH7J3sAf4G6aMDvQxuicafmTqBYCX8heFIsN+NhxxLVn5YVaCWF3Qi
 ZiyV5CdS0A/7MD/LtmcM88BF8HNwm9dek4dWneUcbj1+ecRVBIxCxCe1wspr1CPNZvjD
 j/EV5UH1+mD4I8IvDd4N3rVTjKEJsY+Dgq0HVHE6rb5vVtcx+5FhxmWWirCIe1IoH04K
 fgGmM1b0xizx/MJ5HT+uUfdwgn85qOaf1aVF6wsTKze1Eu6z+It69kqsKtgdasuLXd4I
 TRWcsGAKDDOtCHmnl7Yz7ZuQ/4o7z8rrXAd2M0sjqfcDcaxwGdPqvcgYizIGs6a366bH
 FTfw==
X-Gm-Message-State: APuU4Z8Z3ScPt27YcyErflSIom8bQpe9PEaQdAMySe2YXreRhmiIQ9h1
 mjpLjJZTYBzBZFHPOctL9AfwAToB3O4Cd0fMnzKbz8PxXr7WqaGEUr10/7MmZA==
X-Gm-Gg: AZFdTZcVyeIXJWb7zufxMgZg9pIep4MvuFt7jlyWUQKrd77tO6e1zKDlFaKRbWtjTPp
 iq9cECWA+ONWyYRbrGH0gWqdwwUKjEY0RTz09IxDJdh4ygaJNHJfYM1qD23UPYH2N5KmVIH9dnZ
 +Ld1KIq0adxBVA5VsPJqgFYh9cz75YspbQ6+vs0rTGKCk5Y41ooMxGjEwv/s63B0kReoU0YPaLh
 PG1srwS0hiLNV7YZtUjCW1laW3DCTBp+hPbGCfdVgZDNJJfXd4/zUd8gJB9Gst0sIxW9Xw5ocjT
 6wmQuA2A2yhd9e+ZK9OaCeDmmPDY/DWp23/A9wcb7D9wP2iHjNaahCWVSRd1XA9cfgbT40AwjF0
 kEkvpmvj0ErgUsdQ/GUSfRhEl9y+tk7Z5Zx0t75n7dja4tFtVLM9/4wGNUwDhguC98PcdTueYb3
 vdxzTFnDgMCyOyAJmCdYkgBIjLNyxZasYDdQLt9LVlyocIPMbZcs2Y3X3d4NpYDe3PGx+JoOX3t
 w8G89I/Dvo5vuOlSMyNcY1rYNrt4Qz/XjCJp43T2HW5o0PrSDFlLNOl1BZI7G3SQnIo8sbqtBs/
 CnhEvvJy9+TLBxsAWaJasjklyMIHCZcornJ7KSZ/OF0xtV0HRxMhEgYI/rgfwZ7u5MrVXO4Y4n3
 Jf7tqmMTKfammVPVZYrekdGBIBcGX/YuaNbs/0vILq9Vys5vSsOdu+iehNW0wOs9zo1JQmtrfD0
 +eQGyV1bo6PbJ8/dHg71eylvMTZraJEtnPQC3U5kLJoOvqC+0=
X-Received: by 2002:a05:6512:3ca9:b0:5c1:4f88:9af6 with SMTP id
 2adb3069b0e04-5c1bc8198fcmr11595750e87.54.1796110820157; 
 Mon, 30 Nov 2026 23:40:20 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff993csm8936834e87.23.2026.11.30.23.40.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:40:19 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 08:39:49 +0100
Message-ID: <20261201073958.4044178-2-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
References: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/6] package/qt6/qt6quick3d: fix host build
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

The host variant of qt6quick3d builds the balsam tool that the target
build needs, but the host build was broken:

- it had no declared dependencies, so host-qt6base was not built first
  and the configure fell back to the system Qt installation (if any),
  failing with a version mismatch;
- the shared CONF_OPTS (with -DQT_HOST_PATH=$(HOST_DIR)) leaked into the
  host build, which makes Qt skip building its tools (Qt6::balsam is
  then never produced);
- host-qt6declarative was not a dependency, so Qt::Quick was not
  available when the host build configured, and the whole module was
  skipped ("Skipping the build as the condition TARGET Qt::Quick is
  not met").

Declare the host dependencies and give the host variant its own
CONF_OPTS without QT_HOST_PATH, like the other qt6 packages do.

The host build has been broken since the package was added (36925cb53d).
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6quick3d/qt6quick3d.mk | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/package/qt6/qt6quick3d/qt6quick3d.mk b/package/qt6/qt6quick3d/qt6quick3d.mk
index cd31388529..550f413348 100644
--- a/package/qt6/qt6quick3d/qt6quick3d.mk
+++ b/package/qt6/qt6quick3d/qt6quick3d.mk
@@ -56,5 +56,15 @@ else
 QT6QUICK3D_CONF_OPTS += -DFEATURE_system_zlib=OFF
 endif
 
+HOST_QT6QUICK3D_DEPENDENCIES = \
+	host-qt6base \
+	host-qt6shadertools \
+	host-qt6declarative
+
+HOST_QT6QUICK3D_CONF_OPTS = \
+	-DBUILD_WITH_PCH=OFF \
+	-DQT_BUILD_EXAMPLES=OFF \
+	-DQT_BUILD_TESTS=OFF
+
 $(eval $(cmake-package))
 $(eval $(host-cmake-package))
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
