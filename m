Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96053606A334
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fcryp5Ts
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77C1F61C14;
	Fri,  4 Dec 2026 13:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7M9w3BDd9Jbq; Fri,  4 Dec 2026 13:02:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D350861B68
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389357;
	b=mt/smIHEA0s13h99NvcJbUKxnexpYPvj0Fx/bXFdflynz8GsiySEBGucGfdTgoHxaBoi
	 3fxwvND6eLAAFqbagRtbLG/0IqcsWE/pAwb11pHSjLMZnxk1uDtL0MOHgUD5epHlTPwnL
	 kR86Vc1JqnVCaI6x/40vajVpwj0mEpi12dN0ZgOcD+1uTQw6YbKMoQbyryP12tCwddWqV
	 lIXthBuQ3Sqd/zfd1gtcUc2GC6UO2BSei9RhItcvEZ5+9LVZlN2AjfSBg6s8KB8AMpXSB
	 9KyobHJsVb8VwldHpSZoFfKHwMmCg36taIKWuzGc9h1MOo6m36aCO4X+bTdUohU3Y9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389357;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6HKT6mwsXA5e+rsfaSdGx6LaCpmMpSU7TOZ57ndbLps=;
	b=JA/tG/3KEJIcZZhYvMB0hktmOPj6HnUFY81IQccH4EbQiaWcdF+Z92jZYvPLZJ/f2Wol
	 OWUnAL2IENFyqx9+P+ObJuoM6WhRR7QZ69B4lokIzfmKorp4lE4BHYTntSXyZ+izt1WEu
	 h6FK7XvvTSzcjE33q6L6bmX6OYVH49P9Zalqf/8ydO+uo2Vbbb2+571k27ZoxS/S/Ys8r
	 NPWFbgCzpWB3XhasVQP1h3u5DHKOnqdAa4Ba5ocsDwWAu3Gb+MZSXnd9I+ac3XO2B7Qmf
	 IY0IcErFK6EcO6Ww2Uxx7eaH1XTIzM8DsxVoTYjZciXgWjbaWkPtbi/zO9Hg5izUzMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389356;
	bh=6HKT6mwsXA5e+rsfaSdGx6LaCpmMpSU7TOZ57ndbLps=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fcryp5TsH0NAEBEb2YGacUj7oEJB9B+77ogJjY8dDYG3PycDKUjd4lT55AZ8u8RMf
	 RVSkcgcGdfD475YeJdBS2p1wbT09UncA8+YU/JSoceD3ySsOtPqPVBdcfnowUs9BaM
	 N7bO6xKGcl9Ms9wnqQqPeONeCjDv8u5FfulqKHYGhi3EQJi44XcgzUqskDXH2/nYpX
	 EIn62clH8/2CV9srcCISHO36ZWLua+M6R8ky4kQ/qIetcJkjl04TlFpxDjBQrceI16
	 JB+4SGsrYQyLwcY0j0dg4MDE7T1CRQQBiaakYYa/zz0DZmWBgTeSg5tkqmS+/N/+9/
	 TuAJb4K4mJn0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D350861B68;
	Fri,  4 Dec 2026 13:02:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B7E8E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2879585F73
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vKXAMxhAMBtH for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1C8C85E44
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F1C8C85E44
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:34 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso6185945e9.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389352; x=1796994152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=98nfESYRdhJAp6RA5CjUJUEq7XxtjfNk0JzbxS7xSVg=;
 b=hpCnt4B635XqYa+9Eeido30nHVW9t8m91vYJ+lY6XStCoJwCA3F3a9IAo1apGD9i/A
 RgJTxt9Faah5z0uCTkTaCL9WS/KxEhuGv/sVLiEsFZIR2s3IX1EKN3kF6z1UKe0cUg5Z
 xEqrxDdIV8DbLIT+rSEwHZBt0Jzlte5raht/NWKKg51PXkSK/eoZh6z4eWdr2f2Fr4Ip
 hj2jd1i9AtiIZ2SASutb12oy8uFnEEvDuHwhFUH8dew/vh5irOfS5CmEuZ+gNsc3rdiM
 wh0hfYDVdYKw4qyYKAxqfSfxhGyenFQD/rt+ID8kfnZus8CYwpBuCejXLD11Xx0z36Lb
 FvgA==
X-Gm-Message-State: APuU4Z+WhS1OOciXuwiR5r/wRH3Z5ckp5alxtfx1iWJ8W3sVfKw4p6Sf
 Oe2jK7EkdelWOXyTdLqaKSTaUznM7XPn9GCmsdWED8Yaynx932Dtk8kdMrARiMDpnenlxdfHE46
 ZS3C2WMQ=
X-Gm-Gg: AZFdTZeRMMxQYciHlmd6Mi7k7vUgPYtkn53ZBbxSCDfcc8aA9FLQNSGqgQV+Buhb7VC
 x6luWNPnb+ikxnodYs7NVi7Pj02c2MiybU0xsNVbiG0/TbKPTzQdA7Xd/gwQ74/TKBEKk2AotlR
 VSXCrIBho16jAZhiqb65TPkv0bj5hr5/hWYZ7T5TDz6V9SO4NYs3dpxyCaGb6A8q2bjr9DajSBp
 2eJi+pMDl4lVlud8YdQC4qptPT0LEVwQR8QTmXFLO4BCS9PV1D7hnxK8jKRbOvRzbxYuVLLXmAo
 j+JsiTPSPHV8CS649LOb7ViGQGoEnVUKOuTaJXdOY/XHde0Tgh0d+aPrR1aJjAIa2glXLv1H61p
 RNWtBg2CeLPz3DLfxOooAx3AUpjvxMl2MD3jo0OKHseOir45wMfxoV/8Hy+FAZoI+AQOq5SA+RG
 Cg/nyBxkorP5rQqQpmPzNyY8OTS8cLFeRSg31fq8nBtY7nFolGIVDuN2NhSJzp+jnOZNqjf8OcD
 JJsTX0+H6DTIwVnbtBB/ecu39mdVQ/D9SZnwluUJl56zZQQP6DvLrXfhux88fF7rCxeQE0euM+7
 +mhAEMX0j1rONj28IHLuqwGX+ga6yl0W
X-Received: by 2002:a05:600c:3ba6:b0:4bb:7bee:5496 with SMTP id
 5b1f17b1804b1-4bbeb8997ffmr45704235e9.13.1796389352554; 
 Fri, 04 Dec 2026 05:02:32 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a2e7sm55483285e9.2.2026.12.04.05.02.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:32 -0800 (PST)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:29 +0100
Message-ID: <20261204130230.1525829-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123220017.3955658-1-angelo.compagnucci@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 1/4] package/qt6: drop hashes of removed
 license files
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> qt6mqtt, qt6opcua and qt6websockets have a hash for
> LICENSES/Qt-GPL-exception-1.0.txt. Upstream removed this file from
> these modules:
> 
> - qtwebsockets: in 6.8.1;
> - qtmqtt and qtopcua: in 6.8.2.
> 
> None of these packages lists the file in its _LICENSE_FILES, so the
> hash is never checked. Drop it.
> 
> On 2025.02.x, the qtmqtt and qtopcua hashes went stale with the bump
> to 6.8.4, which is only on that branch.
> 
> Backport to: 2025.02.x, 2026.08.x
> 
> Fixes: ecea4d94ac676ae9e66ce3e8799c0ba7dc14cc96 ("package/qt6: bump version to 6.8.1")
> Fixes: 5ae304d96cb7c4df040ba1bdfedfb09b3d5a3417 ("package/qt6: bump version to 6.9.1")
> Fixes: 1ef39b9196e0a5979581187f15fd665ca390c2a0 ("package/qt6: bump version to 6.8.4")
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
> Changes v2 -> v3:
>   - split by backport branch: qt6languageserver moved to its own
>     patch, only 2026.08.x needs it [Thomas Petazzoni]
>   - add the "Backport to:" line
> 
> Changes v1 -> v2:
>   - add Fixes: tags [Thomas Petazzoni]
>   - say in which version each module dropped the file
> 
> Supersedes v2: https://patchwork.buildroot.org/project/buildroot/patch/20261123212022.3748880-1-angelo.compagnucci@gmail.com/
> 
>  package/qt6/qt6mqtt/qt6mqtt.hash             | 1 -
>  package/qt6/qt6opcua/qt6opcua.hash           | 1 -
>  package/qt6/qt6websockets/qt6websockets.hash | 1 -
>  3 files changed, 3 deletions(-)
> 
> diff --git a/package/qt6/qt6mqtt/qt6mqtt.hash b/package/qt6/qt6mqtt/qt6mqtt.hash
> index 50e63c7d51..cb345f43ee 100644
> --- a/package/qt6/qt6mqtt/qt6mqtt.hash
> +++ b/package/qt6/qt6mqtt/qt6mqtt.hash
> @@ -6,4 +6,3 @@ sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENS
>  sha256  110535522396708cea37c72a802c5e7e81391139f5f7985631c93ef242b206a4  LICENSES/GFDL-1.3-no-invariants-only.txt
>  sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
>  sha256  9b1f50aae6267f9d5e0ceb6775ee86450262c25ec7c0573e151fe5d3f18a4700  LICENSES/LicenseRef-Qt-Commercial.txt
> -sha256  40678d338ce53cd93f8b22b281a2ecbcaa3ee65ce60b25ffb0c462b0530846b2  LICENSES/Qt-GPL-exception-1.0.txt
> diff --git a/package/qt6/qt6opcua/qt6opcua.hash b/package/qt6/qt6opcua/qt6opcua.hash
> index 1c141c162f..ed0602e407 100644
> --- a/package/qt6/qt6opcua/qt6opcua.hash
> +++ b/package/qt6/qt6opcua/qt6opcua.hash
> @@ -7,4 +7,3 @@ sha256  110535522396708cea37c72a802c5e7e81391139f5f7985631c93ef242b206a4  LICENS
>  sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSES/GPL-2.0-only.txt
>  sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
>  sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  LICENSES/LGPL-3.0-only.txt
> -sha256  40678d338ce53cd93f8b22b281a2ecbcaa3ee65ce60b25ffb0c462b0530846b2  LICENSES/Qt-GPL-exception-1.0.txt
> diff --git a/package/qt6/qt6websockets/qt6websockets.hash b/package/qt6/qt6websockets/qt6websockets.hash
> index 57c0301c7f..3387892890 100644
> --- a/package/qt6/qt6websockets/qt6websockets.hash
> +++ b/package/qt6/qt6websockets/qt6websockets.hash
> @@ -8,4 +8,3 @@ sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENS
>  sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
>  sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  LICENSES/LGPL-3.0-only.txt
>  sha256  9b1f50aae6267f9d5e0ceb6775ee86450262c25ec7c0573e151fe5d3f18a4700  LICENSES/LicenseRef-Qt-Commercial.txt
> -sha256  40678d338ce53cd93f8b22b281a2ecbcaa3ee65ce60b25ffb0c462b0530846b2  LICENSES/Qt-GPL-exception-1.0.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
