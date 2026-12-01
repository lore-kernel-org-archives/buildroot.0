Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B953606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n/UKZQDL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUtOyLax
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DEE2780FDD;
	Tue,  1 Dec 2026 13:07:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xSladjQs7OcH; Tue,  1 Dec 2026 13:07:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2BF5080FB7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130458;
	b=rUJYS1wPfw5ttCYqdyGC6jLYvONG0qQHkmCyIqF+TQPLZAGx2QtIZg+ayORvtRgp+75k
	 8/HyQkzYWidqdpBPKEUVSgu+N0sjM2AYnK3Tc7NJMiCaQ1MXaFWnGP2CqfHEGY71ull1i
	 983ZJi/YgvIEDzDkPcpkE3UsNwlpscWXCHn7EsyLtaKvFA8WE86wiFtuDWxxyPx+xfAyE
	 zYX2wQt+kJFxdyRNkMpeszkZ7lKL/Ewi7ecc/vNp/1F9Ps+/gUhdrS8WrQ8WLvpg1o94S
	 CYRLtrHssO2j0EpVMilZaoSkI31JyDPDpPpWub7fssG0BZHdTZh2LSqmZH4Nf5WYpZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=E2msPz0qGu3lx+52Vcb3eE0HoSBicOH+wb8aIN8nKfE=;
	b=ldCRbybChX++ZK7uIq6lBw761Y0oyi84dMaI4ERhGC/dIJlIRxUXhgtPdr2Rl1+q12eI
	 2dTki4NNFR9O8GyNrD37Y6ljWpAer4TKkINv0OVviPP/PG7qIRMChJ8vC/w/iO2/LwhVO
	 m43RlNK1nG6dc5gGBW/JagYyfrgyWN85z/wi0vkKtnBhJ0Vfn3X+3CdsoUDu68HLjCUKG
	 5u6QRiht/RuCIYhc7b4zh/bNPuimNVUtymaPuJhs9P6+VqnadbGxqo4St6C33J7GOQlBv
	 IolwQoCYvbiWJhDhj3mYdrfyUbkvINlDZLTUNMlUC56/k9bojtc2GvvwQ4Xc3hfcGxw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130458;
	bh=E2msPz0qGu3lx+52Vcb3eE0HoSBicOH+wb8aIN8nKfE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=n/UKZQDL8ezkHGSDpPAU7Yn6wiHUpicLxT7Jk+ZEBKAgCw14WDX2icO3hUtmYlnJe
	 NV1cQrdvG8k5pxDo4tG/oljIL77nWhj5/4I3p4gzo7+pZEB3q619Mf6wfFyN+aJu9N
	 ZgPIuEwWgulgO18r8RrhsdrV9Ei8l21TKOaFcp6jswXOIVOg0glBfhtUF/J14YzJaY
	 YKdKiJclxLC1XZtX7iK+ierfMQlhZwy+M6dzjgOMDhqkYAxLor2UALsQ2/YfFYINj8
	 88+XLwafEoTaUk1nRhTaBMM6eeQAt5DtjTV5N6kKFHUa+W2yFi2as93x3YBJgsMBxY
	 WVWC1bOwUJyOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BF5080FB7;
	Tue,  1 Dec 2026 13:07:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F0606D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E254E40557
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IXQ96w_LcMuI for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 06DCD404F9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::229; helo=mail-lj1-x229.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HUtOyLax
Received: from mail-lj1-x229.google.com (mail-lj1-x229.google.com
 [IPv6:2a00:1450:4864:20::229])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 06DCD404F9
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:35 +0000 (UTC)
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-3adff684a52so97368891fa.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130453; x=1796735253; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HWnmC7izvLkedv2ciLErnKQ5JmOn0v49b/QOzhv5pzA=;
 b=HUtOyLaxWqbfjl00WX/SOkjJoJ485CUxg9UpQNn0ZJPTu7FqjoPnpRQQQGJmiQYVPj
 YZy/CuVrQdVp0XEo4Zxn8yr0ttAsIAhgdcFnzVa9iohqPl3j8jxl84veaS7tyG7o98OX
 oksKsXtnWV/1hqYfdJ6Q/eFjfU+HrCzLU0sGWQg3e93uLk+5eb59rRNEDpPxU4M8dDLb
 14YiI59fRgcefXsR6nOX208MaER6KxLf0bMI/40WXGnktTXdfysRUWrue6R9YeEZH4WU
 rfAvhbu2pyvBFBd4nn+bStdpbW0WANRCqA2o6pscPJg/JSF7kbeYWL8n8A7K/n8DBUKH
 mqlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130453; x=1796735253;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HWnmC7izvLkedv2ciLErnKQ5JmOn0v49b/QOzhv5pzA=;
 b=ZZmiu4U4j/qo3/JUFOx1jZvJdiLrJu3ovqT8C5mDODxTm/lTTr1H2r4uIZ+EeFzT7K
 PyRmC7y4YjZgLbYNkTfKK8aF9C8/wU0dfkjQSxGmKdvLz405/RGJdxGWJ70HpKCT/Yzz
 mUCJRujQA9sgi13DdHHcdy05/P86uLMCs36EtUfQn8tGSMtsgBoU7sWno3qZQxLq/PF3
 DxTwvOPjSXUe9+KteX8FpneWJBkjwd1o8u32Ulsm/AmhH955loNhPTWtjQmmeyRnKb1x
 hqRb5d3sSvraGk4z07JNGTrOxRNXARD0yE28aKqGpHNf9CFG7bnaN7xbqVuUo5NJhuVe
 s5pg==
X-Gm-Message-State: APuU4Z+/JAaOUgfuo6I5KmQcpQYdA/fwlDZvPO+zqQezg6KGjHxSVBAE
 LzIHX/vBu/g9qDJPRp8X8HUuG3oB85nVQo6GU1Nw/IRjyOPibQYylGnl17Wp2Q==
X-Gm-Gg: AZFdTZfM4uXoRB0YkcnX2izHMrNNTtWoYjWKGliEzpdMK/PBTpLaJ16XMww5vK46v2Q
 658foosaK3wkQmmNXIAlnVjFx6j2+Ujzzk3ajYNkt6UOvweFRHdtOW/cHZ2a6uTL5hRpKVyrnWl
 CfpYI88MLL5opXFmM7vbEkpBzb41AcSesqPW2Lk7/LWg6inmhhRIVMFnql/3y4LS9B/SbR656NR
 paBm3zb2DyGvBklv/5MLEu3bGfxJ8c+hR/zBTIK0e3Q/zGqSGp650r0gPAad2XFjanSESWm0csC
 KRiUHmbTpRzo3CpAUiMF1ALch2MTgl+g+G3U/ZHkmyIbXQEn0wXYDwjFpyanCoCVaDbRL5UuQPY
 gVI+kxg2Fo1mztwfSPhMk6w37Xz1XYUoNMtYOfsjbjib94DcONHwrjIZ9pVQINoRG8IUdyd1LmW
 C4SfGnTz/XeYm6lmng0H/qvB5L00CZbSt2Uv3fX4/+Rcpmfa4yT0itq+Bvfh21YDQa76PbEQjXA
 KK78IB7JSxwhn8GdRrpN+jDjHa2rpDY9JrNVVurVe8xC10OqAeVvmKQDzjIqIvUaABc5cCxR+cV
 OgF1sZaYUy/iWPY7wYua5WFMPcV5VNyn7hV/CuYED5UHZyGkKhmJ4mzVvWeMa+Ezc/6Uy5QlcQU
 oWKGbonAGOPKmTlfgvUlG3eanx1a6tVy2fPGfeBJNrlU2U7LnWaorNX6i8WXzyYFu3yEt3ufRJM
 Wj1M7g7AxFXyr0YtUYmML+YLKGvykvED0CciL6iMlVPjnvzsU=
X-Received: by 2002:a2e:a5c8:0:b0:3a9:89aa:618a with SMTP id
 38308e7fff4ca-3ae7b7ce4f9mr105628191fa.12.1796130453228; 
 Tue, 01 Dec 2026 05:07:33 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:32 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:12 +0100
Message-ID: <20261201130725.346386-3-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201130725.346386-1-roykollensvendsen@gmail.com>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/8] package/qt6: select
 BR2_HOST_CMAKE_AT_LEAST_3_25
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Qt 6.12 needs CMake >= 3.25.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/Config.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/qt6/Config.in b/package/qt6/Config.in
index f3a540e9f8..7aea40172e 100644
--- a/package/qt6/Config.in
+++ b/package/qt6/Config.in
@@ -35,6 +35,7 @@ menuconfig BR2_PACKAGE_QT6
 	depends on BR2_USE_WCHAR
 	depends on !BR2_PACKAGE_QT5
 	select BR2_PACKAGE_QT6BASE
+	select BR2_HOST_CMAKE_AT_LEAST_3_25 # Qt 6.12 needs CMake >= 3.25
 	help
 	  This option enables the Qt6 framework. Sub-options allow to
 	  select which modules should be built.
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
