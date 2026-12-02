Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1AE606A327
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 12:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HKS/WtHD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mzn4sZkI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D079607CF;
	Wed,  2 Dec 2026 12:24:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wYmUJPwCIcSW; Wed,  2 Dec 2026 12:24:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C461606E1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796214290;
	b=IasX/BCGCcBKobjg8+SAgJ1fOwSEXzTiK9Q9YS53h9+OQOt7U2CQsW9JRMKlUltEqK2f
	 RASgCG+Skp5IpbXRyGJEiAdbPeilht3nbQZr23ORYij1poU/vVp4TbR2SlMzur5S0TsGI
	 q8gcGS2w5BAtMiu3JkjLt+Ykr9u+UbUNKDa3DWKW7/l/CK90hqsJFrSV7woKA/xZ3Qs7r
	 JBO5AHxf9v0t/7srbuntpEfPu5dX+OyPbuBKrbMFcD3sWb0qh5j0PlMljnaOgFxw9TVVe
	 QpVHaaSSDfbeXUSbMVb5vd9sYozawV6Lwrm1QHv1H66As5IySVHb0ONLr/mv+d+1zyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796214290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tARmf2S9+r4lRtUoULFasUu/QMHqWH/iOMm3w8phKAU=;
	b=sLAwdkvQhXTsaZRi6jPio6VwkAI9py3+cI9tReXCZl30rWyYWL/UMb8qIGG2tZ6tGGLc
	 P/EEWffQwE01REDYJf0FJtQfA5EQjFDoAZH+Ui2e74Vwfogmchoa2hd2iEE0R9vtDAWrj
	 WSaefkzxm6Ek4n+jzIvi7IfPkSICgC2TBPPfwSOke4MMMoq1GfGWydw11WiNFocyNEB5i
	 5H2TEcu3upOk/SJPp6U8BOgPAzL/i9m3KDdDtpWvXdRCPk3ZFeuxn1N9l9inADC6YLLCV
	 CVTCLNSLiVeO2+i3SzEsK+TuqW2Fn7JZJHj9T0Gj7befCgP3r+AnoavTQks+F8hXh2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796214290;
	bh=tARmf2S9+r4lRtUoULFasUu/QMHqWH/iOMm3w8phKAU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HKS/WtHDes9Yt2Gw8vd0wA1u8GIE/WLUmL/m8N82FwjRNrsTthFQAX4Dp3XxDGyHi
	 oiD1OeBnTysfCDS/PDcn93b2nAYzgRLqC1BIUvK+OgXxTh4SNddFKF+hiH0x9eOKYt
	 o1V3pbeP/RUks7Uwe21jJ64XflKaNCtRLigaQ4CasbUx0hK0xsHmNrLRhfvvllZp9r
	 UvWKDQszRHbsALN0vA7zVBadMU5Q4XlYbO90M2SWgErAogPILHUwX6wuIJDGBt3ny3
	 9EFDk5XI0kGN8Dxlhh8Js6qkSQRvueJHzB56jH377yfA9aeI8tY9Y7zFVqPk8WsOVf
	 oSmYTT3X1UJ8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C461606E1;
	Wed,  2 Dec 2026 12:24:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E65A34C2
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:24:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D7C2C80E08
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:24:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4qBIvEZ34VCm for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 12:24:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C474480D8C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12e; helo=mail-lf1-x12e.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Mzn4sZkI
Received: from mail-lf1-x12e.google.com (mail-lf1-x12e.google.com
 [IPv6:2a00:1450:4864:20::12e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C474480D8C
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:24:47 +0000 (UTC)
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5be3d5927ceso2555359e87.3
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 04:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796214285; x=1796819085; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EgrctUpW2A2zadlQC/35fMWei8idV8iqjZOaQXVTB5A=;
 b=Mzn4sZkI6tR9zUzpGfCndO/WI/7fKbgukkT3Alm3i9Qr/yJ3H4HmZ1aOU+wZ2+TFe5
 EnjZzr55l5reuNYMtkQHKikpi3S9xaSB4R6biQRR2EyESkrl854ThMlUanpzFJ5hCnyj
 ogUcKZc5hect72lFcg7hdaNu9xu6OykFI6xA0nvHUk/2AGx2vwWWFPNdNnXPHURHKa2C
 lc/kWNWIKIsa4Z8mGaZCKatZhFyw5kGG/IioqRCmB/DeUj3roTv3OInuga55dXMVrg9e
 EUIiCpzpbVurhVyqltxhwCUaz6/WRhkiVMNPQTA7zl8gIDD/d1wtiPekvfCyTILqah1x
 8HRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796214285; x=1796819085;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EgrctUpW2A2zadlQC/35fMWei8idV8iqjZOaQXVTB5A=;
 b=2sRf9AzFZTmgIuUXFapqVn+rJwvF1IYOwgWH8enpUVx9hiH5kEYUfhEGgFcwVi5V7o
 xAbztOh+4/+LZaclp8SP5eRYR5RS94Rnq8U2M9ucLWXxNfamZOcm9ZgrptADcgGo6ts1
 WiXTimn/014RAHwNVwlSmK57cpS/4hdjEuJJ42+x+W58RZMMUNH59ka1ecrgPcR9ebrg
 fN068lUKDaUN/hgXXSlrdhotJiA9JePJo1/tcAmxbWyCANtxzmF1nCf2F4DUBhO1GwA5
 z3gB0VesfmXAp97xcsar9MvhKMphZg1l7XAWIspFrMOemaq+6lGO7mDWi8XHnSIgWukk
 +FJA==
X-Gm-Message-State: APuU4Z/5AJenA1l3gNcQpOuCD5HM2pscwKV/LejAxJv4/5Cv+QL+u9yY
 jkntl3s2mVW6hjHZ3vkvwLTSkul0b6WiPu0whz6MYKk95b3rEqACQ7J9pGXT9g==
X-Gm-Gg: AZFdTZcOZtNjd0EIYkiHRkNO87PS6tsGG9px8vWKc1pixz4bRHZgJM5LOMfDuM9DuAD
 JredF/mS2cYApiqTeNlDYKfH61FXTm2+uS0PNPcy2XLwBplbIXYsi36sdZEmjXTGTd7gwrQeCAK
 M89S/9PL6iF9nLBwkha6pqVo93hVINDbYg/h3cQV8eqP/EylNnv8NQugA4eCs+0FzL9FwTLnj+9
 U985Qi24HS/BuDARZwt8rnlxER57HvssuZ+MLIObIKxLGr/Z/tT4Ci+dSq+YC6zlaab3u0TsOpK
 GlkvF22y5/YsV0FUkuVF6aHawT7j8wuHFavHAsWbxlpWq4XZzJeByo3V6JK6ibl5gYMyXjPo744
 eFtRsDGvNoMRbyKvfjIgMTV+aw0yg3crNuObrCioQtQ65OGr8fjMCPBIoARjkvqvfuX0vABVAuC
 5y8YF/kfvXlxvQftEOH9b3o5+DMFHv2vcZYJ3qanbk2NdyNTU8195xDDoWnCbPvzP0fo2HZKlqX
 7b0fN9AW8Z65N01xE4O/AmuYt8Cy4QTBi5KM6RERHB66IDxaGnkUrn5XjMbJmTmeWDiN1uIyYaK
 p2gmOVo5tIfzNZgdOE+ds5BV6EAG9rI5WZk2HFzIGy8Ab321CDNS5TxKow/MU+MNasCLd3O1yZY
 RzXsdyMgeCTHelzUggvEYCBlKli/xXCZH7yPk/77ewVI+VA3VKZZFNpL92+0MPTM0Lwuq5aE9mh
 H7FNoHIIcp5PkIpkb7DOZ7YKb2M/Cd0QuChksEen9nXwMo4dVc
X-Received: by 2002:a05:6512:3a83:b0:5c1:4bd3:ef75 with SMTP id
 2adb3069b0e04-5c1bc6f6a8fmr11929358e87.1.1796214284927; 
 Wed, 02 Dec 2026 04:24:44 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae8051bfbfsm98911191fa.20.2026.12.02.04.24.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:24:44 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Cc: Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed,  2 Dec 2026 13:24:41 +0100
Message-ID: <20261202122443.3886912-1-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 1/8] package/qt6/qt6positioning: select
 network for QML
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

Thanks for the review comments on the v2 series. The v5 series (the
current version, sent as [PATCH v5], 6 patches) addresses all of them:

- Added a Fixes: tag pointing to the commit that introduced each issue
  (qt6positioning, qt6multimedia, qt6quick3d x2, qt6opcua), so the LTS
  branch maintainers can decide on backports.
- Folded the BR2_HOST_CMAKE_AT_LEAST_3_25 select into the 6.12.1 bump
  and dropped the explanatory comment on the select line.
- Per the patch revision changelog convention, the acknowledgment of
  your review input is in each patch's changelog below the "---".

The bump is now titled "package/qt6: security bump version to 6.12.1"
with the CVEs fixed after 6.11.3 (cross-checked against the Qt release
notes). The current v5 series is on patchwork:
https://patchwork.buildroot.org/project/buildroot/list/?q=qt6

Best regards,
Roy
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
