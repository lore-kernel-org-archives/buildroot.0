Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21DA606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=reu8SYf3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FI6FJnat
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE4E880C72;
	Tue, 29 Dec 2026 14:24:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id STTlcUmsn83k; Tue, 29 Dec 2026 14:24:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E6F6380C47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554294;
	b=i6qXTcBv1lQzF73B6zE4jPRbh3IxTaAz+tlAIunM22w3B4YxftJbooC6T7Rg8Kyj66tg
	 vxEt9K4yqpFM3HE9LVMl5rwKOvFEHEIZCerIZmurSy2FdTM1FlL3TtKmtA5NdAUZ+uVLt
	 8MqFT47WybaEEjskfqC9QIa/Qpsv4fhTHm6QYnBRLEM4ohDFT3HmdUWbzEXAZKKgaWf87
	 ZMJNch1PepUhGBI46gCiWlWNnrbzhTS3NDeDIjjJFmvZQGdDk3B/ZXX8K7UD0e7ovPIkN
	 zpSXsuw29E5zbntVesF/ccsT7ouSxVaL2USTxk2e5vWewgwAWyHDQetlvD+cAvIzFOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=32OFa+cmIr7cI23jrGFbCwYK5/I9f+qhuatH8u4EaK8=;
	b=Pn7W0Ere/ATg50tc72Kzfmkyj8B/6JiURjsNXDF4nfulw9CoLx5AG+k+ZZN+TvAZc4zG
	 LxKcSenvlLM2pJuZ2fbXBzlFLOs7jcN9sROXOmon2fZpOiL6VeA502+gehRsBuThe9Jxg
	 k8mmzcv+BVUk7dvR+iMKYsJJuf9UMEQ0mOW5SYR7iJPbP07cfNKdXVDJ0M7042m/Lw90K
	 tHFluYGyJXhwngap3SWTZOfittxxhmWQkXBatPQQM+lRiPz2ErOIxlY2XMa6IHmXTTtaR
	 eccmVBoYDUNvbb8v2tN8ZfqEsA2AmCl8uRmGS8dSXnRTqFsOpBLE63Pze7I8mCVDaCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554294;
	bh=32OFa+cmIr7cI23jrGFbCwYK5/I9f+qhuatH8u4EaK8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=reu8SYf3oC4aYyVzffP53VuYXj92wzQAJMckgGM+dhPMMbQioH682x1rr2lRYMTer
	 VdUirHRdOqqqqGJWOVfdNLKDb8bltmm8/Dwh9x4BQ902ePPxDcow0Snjsze1RDltHd
	 hkAT9gcNZVfkO1AesZktSTS+edgZyPAgZ9LTSAWiAAt3/HryUuxfpRlTzfBAiwnuiV
	 ku17kjUD8Eh/U4YYGT0RJigJqejNNxhG6w1B0ZW/dzi4PuyQBWig9xrVEnQbi498YZ
	 /rJXzsr79ECI3Hl6vI0vcZ+2H7WxjCZCxjkqGYJMx/nt+56xhDe6XsvTF7dZxwagKp
	 1R9tg/nsRFmuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E6F6380C47;
	Tue, 29 Dec 2026 14:24:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C67F82A8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:24:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B801F4008F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:24:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WW_KzbyUaUs9 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:24:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AE90C4006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FI6FJnat
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AE90C4006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:24:51 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso3449062f8f.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554289; x=1799159089; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VuQvsOtrbnhvzlD09LoIU06Za7RpxK3jPneFIKSqiiQ=;
 b=FI6FJnatGlEahwuG2i8BlW7fAFgxgZQlD3d/5/7/DroWD3epPrRrBqIzHpYmfEdC52
 GZ1QOmjNkh2IknZus1OCWJ49v/iOFgorsBcZ5seymMsU/IoJObjJk1abHqSHcsnx8aHy
 vKIaWmsrRvCsicANtFydLa/PZ0fSutlzjs30zsZJNP27O5ztqLgAT7Djh87KjhZsEk24
 iq8RQSGX9Q67A9KQWAMLR0CquUuYr+OvzMsahks5pkpZHarP9M8HTVRwK3N4UIhlZqoK
 IDKNuxh43c1S4cAm6Vbrc3axi/DAvUbIqSkOQ7V2fFFHaN7hABcxCyvZ8O1ikR7NcbTT
 /4tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554289; x=1799159089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VuQvsOtrbnhvzlD09LoIU06Za7RpxK3jPneFIKSqiiQ=;
 b=niWMxBn86hpVNun0OHaGt6dk4VJWGU28tbSAoG+Qo67HJnM/i4ATFU8vVlQ6AHzB+p
 G4/hhjkHkxIFWBZIZqyT5bT3FJ7EpAo1XLFRnarGvKCVXwLt5kv7QzBnYYUaNfpgupYT
 hBkoPu82cIVvpgdXGIauF/zUDMijEza9IXooEQRYgxlvHpj9Ob+ny0em0g+tmGcPVqHE
 naUNqPYvXC3YBn+no92G0DTzrQdYk1LnvF7fveNRDBalCbjg5WihFk/AgurKI530xDrn
 CV1EDeGONGWuRlJm0rGeU0yU/fNynyBvCkNO6OemucV5/rJ7dPhtXjFfmL6GDi8uFdPw
 l5nQ==
X-Gm-Message-State: AB4q+uE5w6ti+1NSNei3wXgtB9UIIG9Igcqu/4ByHLvk9xT2tbJiwUvO
 tn+dJIKiqOmfA1XPXDN10+EB4V4SRIUj0+Yovy6SKejvc+Cdnwj5NkU9dbiET2+I
X-Gm-Gg: AZFdTZelHVKs6hSAo49kkWX2GDZHGux3EgDckO7OLyIgnKCg/hi5fx+y7KQEbO/cu2l
 jS1UdNCl3T738OvlwnkH86T4O10yj4p1P68oROcAM92jLSceulKY8wCV13I5TmxJspuP2UYDKpr
 hrfgrGjp06ReAntGwma8Vy0z5+/h1e4pV4Eo/HNB70wsyKpKKidSs84n0KNXtESW4ON5YnaHfJp
 2K1k4gFy9EJYG01mF7RN9EK+V6/LxoAPJ0dTCwh6r4qWruXie6k+7L0wtP9loyLtnpIJr4Ja6H0
 v/kXUUWkk7cDxei0NzZ6KwxPk1z701LFAQTkkmQKV9yf7Xhs271qEZ9WEDNEGVse3feiVtcOw3u
 jQ/lJ/jH/fyJ7JFehJ94R/4AlQNVCG9D1WOfu6OeWWSrvOIb8CjWZ2Zc4V79gJ2S0f/NBw2b4Sh
 U5op7yRnQgic5shekbJLc90WRdeDky55ux+B3jpsWwweVwF4tXSPbNLzU4YGe8a6kJDyUQYWxRm
 ECZz43vIjSXlmTTMMmF2Gazolac65A41Y3TKV9T5ILZmuyP7OW0R0q/noEHa6P1+br3Bn2t1WGS
 1zEpuwvhBonYNS7ddpG3tmQUAC50Em89pSnCK+kv9n/ZlzwuGzgPfHJ0NIxviQlSdAYaE+FT+Ky
 eWwH9OYJDgHFV46Hgdg==
X-Received: by 2002:a5d:5f42:0:b0:4f1:5344:3c13 with SMTP id
 ffacd0b85a97d-4f153443dbdmr28865953f8f.53.1798554289064; 
 Tue, 29 Dec 2026 06:24:49 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm44941486f8f.41.2026.12.29.06.24.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:24:48 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Baruch Siach <baruch@tkos.co.il>
Cc: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:24:47 +0100
Message-ID: <20261229142447.567254-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <87qzf045b4.fsf@tarshish>
References: <20261229122629.3921987-1-angelo.compagnucci@gmail.com>
 <87qzf045b4.fsf@tarshish>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libcurl: set CA bundle with GnuTLS
 and mbedTLS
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baruch,

On 29/12/26 13:52, Baruch Siach wrote:
> The last sentence is not clear to me. With this patch applied we pass
> --with-ca-bundle unconditionally when OpenSSL or wolfSSL are crypto
> backends. When using GnuTLS or mbedTLS we pass --with-ca-bundle only
> when BR2_PACKAGE_CA_CERTIFICATES is enabled. The reason is that GnuTLS
> and mbedTLS crypto backends break when ca-certificates.crt is not
> present. Is that correct?

Yes, but they are not the only ones. All four backends break when the
file is not present.

If a program sets only CURLOPT_CAPATH, libcurl still adds the default
bundle. If that file is missing, the connection fails with error 77,
even if the CA directory is good.

> Do you have any insight as to why GnuTLS and mbedTLS behave differently
> than OpenSSL and wolfSSL?

They don't. I tested libcurl 8.24.0 with "curl --capath <dir>" and no
ca-certificates.crt:

                 with --with-ca-bundle    without
  OpenSSL        error 77                 not tested
  wolfSSL        error 77                 works
  GnuTLS         error 77                 works
  mbedTLS        error 77                 works

GnuTLS and mbedTLS had no default bundle before, so passing it always
would have broken programs that work today. That's why I made it
conditional there.

OpenSSL and wolfSSL already have this problem. For OpenSSL there is a
pending patch:
https://patchwork.buildroot.org/project/buildroot/patch/xxphlblukou5lkvmaskvh5ojthysbluh7shjhw6fyjd4csqnna@oyjufu7hs4wm/

wolfSSL needs the same change.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
