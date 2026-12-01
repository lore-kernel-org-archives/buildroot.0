Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CD3606A329
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RelDJ99l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLNFFVHv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C67B06090C;
	Tue,  1 Dec 2026 14:51:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8TnVyRYpPJ2F; Tue,  1 Dec 2026 14:51:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3EE3608FC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136675;
	b=f1HdnRBUmwyoVmtbUVw6AbnIRT74del5QlbMf4BDa6tPNoXXXtfTTULtpohIeQm4FDAW
	 1TrF2VUTgmgKAgwZWb2C0Uog6QiISqFJo/Bsl5I44uzAE4jjiTGnTlltg8+STI4XuFMwJ
	 tY//GudteD9l9a169dRwx7QwG7ngK+rJ9D7VAqEpneVN6vxcanSmStjKZZErnK18rF/c6
	 Y76Sad7ykTFzJY5EnTyQ/YFjwkIo4XbwwojY1OShN6wL4CSzGrIPOIiucB7Ej5gyNvHt3
	 mFK6nGuZ/2LI95ueq6jkKOrvQKia+1I/IMI+6YeTkCxdd9d3Gm5cUwroTCkgR1sIE/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136675;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Z4poTQXMXdtrXptPAQTARNisFGwzBad4H1tRObPFvHc=;
	b=QSWO7mzAlde1OWxeVgJK2CyJMxJIDdLOv0v0gnp6AojGBMw1zBe9mpBrFj4aLXP+vk/B
	 /sLp2OzpZB81EK6PrPR3BfDAjVti8BUUhoNxYkRRCQCosTnS4puzvFrOtBBCn2b6SzPoe
	 Eekz8uLWoCQC7+v5rO4Dzx0nZC9Z9UUsZqgJ/9IGKrivPCXoFGdQR0uIR8iBcSFxafPa9
	 rw6iDeb1PdiTSw0AXDzXAjL049tz1tpGJgUCjGtj3a7okhtKYLPKgs1od3xsqtM4IOJsB
	 kMwMPraWEuaW55j63DXtWG2IBWOA/J2Bh8BAKIUbnFuHgzMOtQ6zIOo/JrMGOCkDjIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136675;
	bh=Z4poTQXMXdtrXptPAQTARNisFGwzBad4H1tRObPFvHc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=RelDJ99l/q/6SR7f/o+8vHfCJd4Lt1eHYcmWCb/Zi8SM0UIMxk2G0ostcKDo6adWq
	 MQr8t9I7uI69ME9bLsL0M7gaK6CtwJgapWjLrvUK2Hle67kukMFNxPq5BwJX7XhPsi
	 HNFP9OwO5xEbq8S/dVaWy6Izz2MdFXEmu/2VpovVCVg/M1TuTc1EnJAQbqIN5AwcG5
	 rvkvdrRnnm3jk0umGWru5SsI5K1V56++AwnDyqmG8g19T7KDY9XKXJmYh7aIJ+yc88
	 Rgj5Pv1WnXub3nc8kFNZDgmMIONU+IF8CqT0ALBt1h+epyp8YWeliucJNKsF1XTmyz
	 weag4AqMiP6Kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3EE3608FC;
	Tue,  1 Dec 2026 14:51:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DD89049E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DAEF940111
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uzWmQTKjVGmM for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC32240079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22d; helo=mail-lj1-x22d.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZLNFFVHv
Received: from mail-lj1-x22d.google.com (mail-lj1-x22d.google.com
 [IPv6:2a00:1450:4864:20::22d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC32240079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:10 +0000 (UTC)
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-3ae85add512so101781791fa.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136668; x=1796741468; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HTG6QHeCfuxmPXbVhYL/Bh56c0p3XXyo/buYwEQ1xps=;
 b=ZLNFFVHv3iPD1m0ZW/I8RAVoDzjx1zSfElMnej8iTMdarZ2lZTHAIXCZ3/iobBMdwr
 kQfltCyZM8T11a0xW9a9mUXwyIafsB24lJ3cLqMj4ICKZL2IP4gKM9hDJ5Cjm7Xnae+e
 HN/ab8oRIzf4sKX4Kf7KeXQ+rb5IaZgH7Amy/O5eHcpLQK1jvR5saRDe/gXtING7KgTo
 0a3yibBYjDK8hNv4YPtSFqXoKcptJ7zGQC2gQWizOevZxmWVhg9uVvQdcy042Ufx+HzZ
 Bb8CGPXek+nA1eaMX6HwghsKy6IqkJ6TVavP4YBF7O/gAhuf41XG3sq0EMG2S7jgzy/m
 tYGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136668; x=1796741468;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HTG6QHeCfuxmPXbVhYL/Bh56c0p3XXyo/buYwEQ1xps=;
 b=WHvFKtPwP4CLm4WyxsABgbfdFFGr1cExBp40aN+E4WIvksda8K4T+RzkvGFqAl2pIG
 sMIB3H96KnNsMTNNdml2ObjoGLJfKpWeAsk0BaS2QvUJI0rtwOHOQ5WVKXDTzjdw0U2i
 bBm0WV8I2e3BzasJkrOKVHbN5Zj0V7eeZcuZ0Y1yjrolSfWA3dSyK+F2d9rzsxBIhMU6
 qctbKooOngljObTasbKmte5luIX7FYZoIgk0F3LUiNFXSscznv3ne09Z9sgeKFeH1E39
 qN+rzHlWVn/NCUywCxG0rkhQZC5WRu6YaoSElGuuXcGcPni37fGd209AmBunmH4Z8Uhs
 yXqg==
X-Gm-Message-State: APuU4Z8RPUtSCcZ2R3ZrptpGxyz27nRMTCyGT4yhk5vSG4rF3H9uZ+BI
 WX7zzg3f6nGLeGTAb1lkEX7GDkfDYo/MApPHpnAxcqZRIcaX87NGcf4fUNckXQ==
X-Gm-Gg: AZFdTZeEqm7TLNInQsBdmUb/eVAR8btldRfGX2pnSerZy4nOE16PxUkzISqzr22Gvo/
 GSSaUE7rOpi01S0fieSAEa7jf14GZGXsZ5PsVISlM4DTMmIEMENakRN1ugdZM2rwJXqna8IKdcP
 Pm9Z+FVjti30fYIWiT96geKQqtS5XhyFHgckdVB621eCBx4/BWuSzhwMPx0ym3xjE7Ku3ScJ/lF
 gIbkCrkl7P/iBSuyOMrb1uWVgDcOg7o3JsKOAWm60MOwuoBsncV7QkegQw3Td+zEAcI7xi4uIIJ
 1Hu+9q6+9doM2cGvnZXXzG20CqfkQ7+8j+nHH+ue3A+0Mjf3rWcH5xgMBZNQK1aiMtFngx0YpDc
 pLOQGeg7tha/Cpen0on2H3zgd527pVbnU/3ECmcGH+LBjYt0PYnaj9aTp6A4DwW8TKlWqoNQLsx
 d9tDRdsaL8+VS9EutGxZ/ejFULqFuOdhQ8XPI+DjHwrcTkuvdeSW4S/1VJmVfaXdx7VcMa9IZpd
 dcVI07zbjg7QruzR6Aw02vVcTWXtGf8rn7gffw3vQjw6xToiQw4Pssf4X9Ee/cvQ/xuyoXdmz7l
 7S4mrMV1WV08RCwvRAJY76rsb2sG0qLgv+6OnAep9skESnEWeLlvCrv+fUwzIlatTEFYM7IaflU
 qAYcGuZ25Jma/Nuq/Cxjtfopvq3iOCPQin/7+dyvDrL64lCj3R1qCSaXQYslxv65X/sSSfAlWnq
 MLMevEQICde93XiFfwi3C1YgH54rnxk0r010Q8GV4SENOFZCiTZiPczhSK7eSYiAXZVCnG
X-Received: by 2002:a05:6512:3a82:b0:5c3:17a6:7bb1 with SMTP id
 2adb3069b0e04-5c3411b8618mr4294513e87.6.1796136668170; 
 Tue, 01 Dec 2026 06:51:08 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff86c4sm8908148e87.22.2026.12.01.06.51.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:51:07 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:50:49 +0100
Message-ID: <20261201145058.610486-4-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201145058.610486-1-roykollensvendsen@gmail.com>
References: <20261201145058.610486-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5 3/6] package/qt6/qt6quick3d: fix host build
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

Fixes: 36925cb53d9e13d63089c84cc027b08c79a1f8e9 ("package/qt6/qt6quick3d: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

---
Changes v2 -> v3:
  - add a Fixes: tag pointing to the introducing commit (suggested by Thomas Petazzoni)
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
