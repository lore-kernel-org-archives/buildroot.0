Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0D4606A327
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 12:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RxsKODQr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K53lnD0M
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0DCB60703;
	Mon, 14 Dec 2026 12:26:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6u33GbKoIOuR; Mon, 14 Dec 2026 12:26:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B646606DE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797251203;
	b=EF8slF24h5Zw+ynaToq3GGrnvzad+P9saTEvDBJYUV7Ngmhgl33YaJVAi171J0RFYRKE
	 zT0lFX2BJ9TkBIP4mPfA/i9dKE6zcG+SwqPe6Yap90hpvhITd8MqrjtnD5R0fzDLajgy8
	 clzpcru3EiqMItnWsIsHDrTCiHMbvKahwlPnd+IGYlfKpYhC+2VV5fC/ArtZMaF3uXkDa
	 pndJBWjFTH01/YFvd80wNQlzrMMXSBmbS1RgvLyTFqpcfVGs8pIvUdGUwDMG2XSEuJbMj
	 vd4gboDwNyYxrIqHgR4H0hQAQwxEr6cEjtKKuGc2UUKUFoNhQCkmqyotvz35Ef/brFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797251203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=TzLZwioCx9B0eJ22nKTyVc/DVnOCaoHDFoO0JMWI6pg=;
	b=N0ApyNFHr3rQTkxWrlBiWG0MnQqGlga+15//sV+o2vjWdjBr0dXRMOQsiZZRDLnuEcnk
	 1r2ThSol5upivQ0aCrLZaRcYLnk2Z+sKqV6h22uMhtUaxFYC3+4P0OlboffmYWB/MLlxD
	 eM+0pFYRHDNPuNV/E2/d9zer9l35K4Ue6UhuqZB3rvj12lWqxEbd10TBfhl1/jpb5vFiI
	 BGF3SQ9c4oFYke64AsrH5G1JB5XoNalLhi4eq/F1V4BNLAg5YCjN5CjxCBSj3HFU/+Ytv
	 ZP6GrwKhEkrL3ZQRdt+5rpOBVeKvAOInQaDDvb1dmPLDX88Td/RU57lCbiiNBY+L5uA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797251203;
	bh=TzLZwioCx9B0eJ22nKTyVc/DVnOCaoHDFoO0JMWI6pg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RxsKODQrCh5YoOzbiylqhIzNBKHANp9WgC/wRXwFf193QcpghUV51xz1/X1K72Fpv
	 dD5qDbPvW2dXa8gTYCeXeybcrgLVKu4TKWy+PjfvAerPaJhXQP28vnZGo4PXxm9GqJ
	 rAs/NfJtqL7vNhqs4WeE3ydShgZ9CVQmTLpKRabIloGOB9oOM+aQ4aUtqDlMKWEVpl
	 yTGzbbIbd1p+ScvCzxpNTIggLehpR1Cn3BVxCM136ZLxZhJ7KgZBOTk/DVY5kW6DvC
	 pRg0F+879ji/GY6zIe9TzBwvJviH1Rti9IN/2DWX5q/iT+Z7emwPvBKdw/gCuvBy55
	 IPD2xkiJ3hjNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B646606DE;
	Mon, 14 Dec 2026 12:26:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D8B2A1BF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D5C7C4012E
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j4-WKwSL7Mwc for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 12:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 21D07400E2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=K53lnD0M
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com
 [IPv6:2607:f8b0:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 21D07400E2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:40 +0000 (UTC)
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f49f3fe7fbso9359635ad.2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251200; x=1797856000; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7VwJPIUTmvxyOFZ+bX++YevxPM9BJRuHW0yBLoyU+7s=;
 b=K53lnD0Mvn8+cmy+7+FlbBN5ovWruIrRdB1AtbnsK0LJed3lh9UvA6yL3E3D2L++Mx
 uQahlskQhC3Hn9kzjIPa9OEl9Bq+WlwxE1KPaIdFzEXAqxbSsXoDiEJ/fyXacK+Dn8oZ
 450DCA1splQ5Tf6nJqqN/aKD4Yc+WCC3GafiDt+j3+YsD4QRo3z3CY08wzb8gE8vD1TP
 QsDQwHS3SwkWotpmRtyf1CRiAaSOvGgcHwmImGm9gsc7aIQGLJg87f9hjUanYfdaQYbH
 cJZAQ+F8TxMMSBfoP16cTfva/U9xTZFTkMiuLMrNGyKxsaBpYV7nptvKUq94ygpTbwTv
 xjCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251200; x=1797856000;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7VwJPIUTmvxyOFZ+bX++YevxPM9BJRuHW0yBLoyU+7s=;
 b=HShqGK2MhmevPD2XQ6D6Tpd//j2L7d4Nt1K47a+WINWNwqzpkcnb3bPna79LuSjMGV
 qHWjmRmc3YksPTK87wtaIAhAYkQ33r0fFEw2HR6o8snnK5ubQOrzr466EBz11vFueX1U
 LUz2JfruCJJX2dM2MD6xuLlekW3xB5Uvj//mXVkB99hsVel+kDYv4dcDYNp35nqPWG9b
 sP4DSRWXm5D6RFz9RS70iht82ljy6FoAV8OfDuwS1eczbVtjoFsX+WDqH10xGCwE9FJ6
 4m8aIIUxa2c16KN1YT6bFy6x18EXTELdnDST3SVZpwNLSLUAgmn6jVcbZgPLABBGdukT
 OaVg==
X-Gm-Message-State: AB4q+uGxWYeZOTa122KcUNh8ZGTao3yjidllFECvLhxzirjHSdylE2EE
 LAvAdB6RlaCFkvH/i6VJRPK7Deu7psYELj2se76GPL+SGr84llB6EwAW+4o2qQ==
X-Gm-Gg: AZFdTZdkb5/eTd4Q4NoKJbQ72xAjAOtcYyNZ/5qmXvvrdiT2pId68nwIA+bvj1ZkcJ9
 6S5D817LdnrDqoJZElg9M0VSsrcTw2PTn5wROjfnyqAQxhdt6IJiSPFIcASnX6zkKclRIk2LFRg
 fKcgSUYjzi6ric6nKqsnFoJ3mEO0FBO999yVyXLMbhLvDWvJj8O26q5FmzUbDUkiH9oQG2WHOck
 D4CH3h7T2nMty6yjo78KLsA3NdrFC7AaBvEdEbvXEsQjWNAnqUgR83meBWXI4+oYJXphtiSMkg1
 1NCSpCgEqwUbzgjJL+xbKljUard9rQMO1NVk5U5WoDroramR6cG5vN1Et9IbO8y0cH4hv1M14K2
 LFKd2CXZkyt6RRfSLD47Pu9iRngodVdSZUW6MD7yzadFth6FiObskUezyF1Mwl54p5e/rZOUqMH
 4ei00f5yXMNcFlz1W/tlOpR4kvJpTVnhMk9i9+pT5rNcBiHzJGius/36vIf2FowTug1D6msMNDQ
 M06G1HsckQQ2Ha+FvaqY6/5W1+FRZudYTPjTB6kJX3OGlWkk3Q7c5ol+B7Z5sweO2S8OMAYEwmY
 nE+9yLzKQ5czROzjnWjGjw+Iwd/g9ajE2fafFHtN4vcW6obwi8r7wgqdPO3hZg==
X-Received: by 2002:a17:902:c402:b0:2f3:c705:6af6 with SMTP id
 d9443c01a7336-2f49f59a5f4mr52092785ad.29.1797251199730; 
 Mon, 14 Dec 2026 04:26:39 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e1:13:cdb2:46cf:e836:5c4f:e2aa])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b70e18sm43474225ad.44.2026.12.14.04.26.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:26:39 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon, 14 Dec 2026 17:56:26 +0530
Message-ID: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/4] package/tcl: followup cleanups and system
 libtommath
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up patches for Marcus's suggestions on the tcl 9.0.3 bump:

 - Switched TCL_SITE to https://, matching package/tcllib.
 - Added license.terms files for bundled packages to TCL_LICENSE_FILES
   and tcl.hash, and added HOST_TCL_LICENSE_FILES without tdbc*.
 - Added host-libtommath.
 - Switched both target and host tcl to use system libtommath.

Tested using:
 utils/test-pkg -p tcl
 (Result: 6 builds, 2 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

Shubham Chakraborty (4):
  package/tcl: use https for download URL
  package/tcl: add license files for bundled packages
  package/libtommath: add host package
  package/tcl: use system libtommath

 package/libtommath/libtommath.mk |  9 +++++++++
 package/tcl/Config.in            |  1 +
 package/tcl/tcl.hash             |  6 ++++++
 package/tcl/tcl.mk               | 24 +++++++++++++++++++-----
 4 files changed, 35 insertions(+), 5 deletions(-)

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
