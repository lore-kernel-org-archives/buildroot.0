Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3DF606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 20:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VvPmDBjl;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhxpgK1F
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5AA5B40576;
	Tue, 29 Dec 2026 20:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KI2xPUauasz8; Tue, 29 Dec 2026 20:12:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8CE864051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575174;
	b=C6yVpxHOPY4ZGSkHp8vYHEmLU7qhz3VkdAQ5jdVqnT4mg0grSX37T2Kw2PqPT3Z0GGcd
	 3dcA+GUX/TKf+7ruiQcOX/xzWHIzVbebzzqWGqKppfCy2i+vbsYMeEUgc4iVViomQkgvm
	 9x0OvJ3vKlT4h5JggWLdO3v2hDuxCIbUjPINBaXK1Zv+lGYy5nzCMCiBA8SLMXn887NfX
	 Zbm71KLpetOuE1YkVOBywuJDj1hVKwVUVnQLthQt+xPvFQlDmeDHcYCY2PR1y9HRmDU2z
	 QypOF0SwoI6GBEro1BSXvYNL++8jjskcVu4qwfpvCtxn3GanP6IZayl76+unWcMBVtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zWm3oe8pMiKfm+QKBV2TPg9axD3UxO589cgptEx9SO8=;
	b=CaBPaiVsKKqp19jpON08eYZFKEaaZOVV5uHPuwOhexjTvIjhyBLDN+UtJM6MW+hP7QBy
	 0UFU9jK0WWFR4rFw7IhXMu3YOf3oCB4santNAVNNa2V9rAR+PUpRsnPd+GFnQGEY9biig
	 2ab5DiFW/UPOLRczzI4atwTx4PaNbObf4QmH7Xfxq7IIVJ8gy+Wcm/2jHPVpYO4WpUmeo
	 di0CJobbNRUGtnj8utgwGnY6bCAzz+WVtugU4GAE+9yO1pPIvWcHSUneqtTbyCsU3ukTM
	 0GSOI0en0iiNItSe028sb+tWRMtO/Tb16HCE+KzT0CLb4HHeomH/L+aPimDlbKFWlgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798575174;
	bh=zWm3oe8pMiKfm+QKBV2TPg9axD3UxO589cgptEx9SO8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=VvPmDBjloLZzJKizsNv6XEzDVVTwhNXxaXR+sLSmmRr8lxUFXXYPDHc8XSXZmmSMg
	 fQlkAur2jlU0o5dw6+tBuaais/qU3lMYxJlcLUJwooADau3tn/cXy6jKPFqbpWE73W
	 OPoCGZ3gaBivoIQpoaMEgZ93vbFExVcp7/DVywUElPdFSp0ZKpzC+0Be3fQIGwES8s
	 jzsqicmyB3YsUEQUzoGmMbI7NBB3970wMlAJMb2HlFyo0hlDpdBlUu2X7Dv1Sk5tdM
	 FQlSIBk3APyaaBH7flAtPzxDwbwwW+VK7vJF78mh4spF85JSWuxNhPbkWT/iCR7OIQ
	 Yc8n/OmMHlgAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CE864051A;
	Tue, 29 Dec 2026 20:12:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 97C04296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:12:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8650A6067D
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:12:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i4XDFQ-8252g for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 20:12:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7BC1C605D3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rhxpgK1F
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7BC1C605D3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:12:51 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so53116205e9.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798575170; x=1799179970; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dwylx/kSsd0JaCfAsyPbda8ta5Zyhs+T31m/HVQbRmo=;
 b=rhxpgK1FMfvqYhAsmGjpT7yjcn6pldYS5jBBWDfthnrJjeTalC/3Bx3OiUshiJoJYl
 oPmyNCPt267MiN8MYxxUAbNlaLYwX3rdmrkgHLLDJJTd6p1dlb/XPs1CHiyU2qKi0/+c
 iJo5/+GCxBQPFk0mUQ+SVTexdjGMiWrwoxMsxSS/qJrOq86DTORXxynucN2JAAQAnsGc
 QYJx3BHQI7wYZU8oOOIYDzHa5Rt/p3VvjmobUnpFcyy5Uk1mnJZL3Ua9gxfvtwDxNEPn
 VY6LtK9x/nZ1RCn4jA7qSouqU/vPsPVl3g+JBmnANrzMSlOHxKOtFFhQfrRnGVYFWHPy
 1p9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575170; x=1799179970;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dwylx/kSsd0JaCfAsyPbda8ta5Zyhs+T31m/HVQbRmo=;
 b=AsO/Zd710lQ2vOqmveSPTOmzVyCryjxMlXet+3Waip7KMlz1/uY8lTydgb1IWQDpGW
 5C7SZCM9GP8madnn+Knz99AbufNjPz1QMTQqaNrMqs103jjNbfWDhlEqUKSBzvS3YVD0
 fp2FbJxI1fxIMVdyEq25L3UoermjOpADokZp7ZQIDcrasRCSdzfqI3++lKC6Drxiui1Z
 ihfRDBqWFUvjsm5jr06YA81RNPBz1EmzADZGY60PMMrU53sVedGJXuEf1e/+Nc/+/iN5
 1v23hsvNAcPEdiFXtw1eNLRNuPi7czNtNBw4SsOMp38vjo4nbNu7rqA6NJhUGTBTOAWK
 xY1g==
X-Gm-Message-State: AB4q+uG0efTF5GY4cHUABr7w9hjILF1aaHs1qhDM7VMZRODo6pkoI2JF
 j0TN80BPeieORJmTEBwVBybU6wVtckTL+qN8bum2wtFtgDLDDvRe9I3a
X-Gm-Gg: AZFdTZfF3g+pRxPoVV+rYKvH+xZa+Jxl35mWQNEAQ5zy2t6FIlyeGdrW5I1OJIN8BRZ
 F4dnLi/gl3NfenxzZs7CKHZJ+a7eNiPg86M9kRUo2PXSN2za+5HbTdpsROSyOWf9dkUrYBcFrHM
 4dJrM2qAwCS4wjd+DWvmPwSp4CNAaiC3e945ssSTh1fMgoYLDip9we7wCscP6/A4qJUekVFHk4L
 aUPoiaB40kFw8FgHj9Bsv8tyHkelkYfkjW9h/jx/KbtsiijyGb1CncUUvsLE8khnwLmYjhICHCz
 KAep3lY7JYmJh56d+j8v2dq0CYCh6K3voLYlakAO8voobMtLlX5Z2CHRxydXHhNYxPx9R+g9a1W
 hdAvfzRjbJKaNO8rsu+spiD2kKD3trRzA3Av+TIb7zKEzD96m6n3X7C3p/EinDN/fhiFas7p2K3
 CMNoCgntoC0a2umtSTU+b4rTou0NNfmJY8PTSUAt/MzF92hvTTFVfYUoWht3tHkegqKpGoF+2gL
 jnvmrCD5/XQ+oGA+vNJdxkMvQvuVFfSTh+B/RMAfIPnpQEzOX15rkkV1BFEOE+PuVz66Ya+g0AA
 XZBQxCnuJXAt+TkeFw+ak+FXyQaHfk3gZrRNpc4IiELwiOZKilUjq9pm6BP7ZCqGRAMMZDK6
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id
 5b1f17b1804b1-4bdcf8be67fmr364901105e9.29.1798575170139; 
 Tue, 29 Dec 2026 12:12:50 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm754839095e9.15.2026.12.29.12.12.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:12:48 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: thomas.petazzoni@bootlin.com
Date: Tue, 29 Dec 2026 21:12:47 +0100
Message-ID: <20261229201247.1630486-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azP7J7NWkNa0hTdA@windsurf>
References: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
 <azP7J7NWkNa0hTdA@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v8 0/6] package/python-pyside6: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: dylan.bespalko@gmail.com, james.hilliard1@gmail.com,
 roykollensvendsen@gmail.com, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 19:26, Thomas Petazzoni wrote:
> Series applied! I had some conflicts on "package/python-matplotlib:
> support Qt6 display" due to the very recent bump of fontconfig that
> added some additional "depends on" for Qt5/Qt6 fontconfig
> support. Hopefully I didn't mess up the conflict resolution, don't
> hesitate to have a look.

Thanks! I checked master, with your follow-up commit, and the resolution
is correct.

One more patch is needed for matplotlib to actually work:
"package/python-cppy: fix build without host-python-wheel". Without it,
host-python-cppy does not build, so python-kiwisolver and
python-matplotlib do not build either, and the new matplotlib tests fail:

https://patchwork.buildroot.org/project/buildroot/patch/20261229110800.2860196-1-angelo.compagnucci@gmail.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
