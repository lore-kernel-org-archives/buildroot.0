Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA84606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rqv5wcoW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tnq0svRq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4794D409A4;
	Thu, 10 Dec 2026 11:16:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdAaQTUQge5i; Thu, 10 Dec 2026 11:16:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76C6840B07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901377;
	b=DkrnRvSmz7suUyr5ndgBOv1KcYKiIjTL1mw66aS+tRQa4mfBFIWM0q1WPhYZ3HmW+n17
	 w26RmIlk3nFSlWRqdx9pDFTRgl5GRWd5fIYUnosnuTJuPdmJ5jPNQtaalRYwArK1QQTqV
	 w3fmlnnrIGwwUhHRmw1bP6SemRslPxESi6lor8aA6j6GetBzMKgjpPDRHK+Sv80sIs9wF
	 tUWkDAUX+YdUwDUOnEb0Y4Rky/hvcHefa5WfGA4bZGjcDpqBntYWwKeStXwBkFFO95hhh
	 GV/0ftaUcFxSy48vwdZSA3huBzu8r1IGbEOwLe05c4TImOL1hBcudWlTCwPpDqg2GEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901377;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TFuBh2Uf3HOBCtcU9ALMmR53HdqPnKBdjY4zUHqaEYY=;
	b=pp3Zx4XSREM5w7CKdzQ/yMZvPDvPeVgIe9BaO2zH6RF05qhaxmyB9m9pAEQZRxXa7bw3
	 /Ih5A6G4A79Sb44dpNevB5ugStgaCN+qVYON3EjF3fwB+2jjlIiHLelMuU9tS3kNOK30o
	 1Fl+bWDUhaosNC4mJh3LQElohu7HKWQcDt2hCFiGoD/tlIzF3NsJ7YefkVJ0uoJQ1JNWk
	 Ed6x4OUVyG+F1CZYvhlFh3DAAU3J9DRWBYnVwK6Xeo723ilM+4yBCr57xG4U6udnWIo1c
	 U+jo7YkdH197kDRtwNBDNFr5WHh4+QHyNrnzDabPJm5dMZB8Hko5y6u0hp0pFP7VkyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796901377;
	bh=TFuBh2Uf3HOBCtcU9ALMmR53HdqPnKBdjY4zUHqaEYY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rqv5wcoWW51KaetJM/6MAog7vVfZ2dXN72tp85y8vMmQXRSfmbDP5b9qFqHdiZslQ
	 8Oa6jgidbvqSjFV0nSjr1GMrk2j89f+5TjKlAvh8FgVCVlwCwjwJrTdgRaD1IGW0h6
	 vRzeKI6vc6hxG3WuavfrD7TNqqHrINnBGP3sDbcB+8IF88llJYPegeq5XIC2nW/mkj
	 lA25bDNJjwKOCJude11RXqGGvR4WMUb2CqLh6TvTgxjoOpiWnfmy3yBjOe/6tMYKJf
	 mq3lD5PtNhuGQgWdeQ0TtuBXphGMkDOkpwz/LzyFadJSTC8RFO1kNmn2M74SKbdS8+
	 9cXtBxORO4ENw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76C6840B07;
	Thu, 10 Dec 2026 11:16:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 80ACF2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:16:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 667CB40607
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gkpCpW7xK_B4 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5971D400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Tnq0svRq
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5971D400BC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:16:13 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1082so3375335e9.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 03:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901372; x=1797506172; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZflqLS1PJl6XAb+ZkfJswiY+mPWRN42tcJzYuIp/Dp0=;
 b=Tnq0svRqtbjrPQhZlC7C8JyEKF21HaOWsZH25KfxToBPGvvijOIoTA8rS1/1DTxY1O
 //nvqY9AsHx8pJquUjGDgGy9iKFbHRKe5S4s0o3fYZazyoI8SH9uwhmtoUgAmOYi203e
 C4qtG6lMmTLFBpZT5O9NKtM7pCa91C2KSrKUf4gWoC1UJfaA0xprOUoDdW67/jPS+jdI
 dmxtSfJMULnHuUl2+TkeIieZOD0zNqY20G51UIJtZK0kx9L+4v5uxWeRGFEW//gjyprY
 6wjFsyvw8Mf4pLIERmBytdxt+eLHIyQXHO2qf0iRfej18ggh/Q/SiRpRO0/D3EkPpfwp
 qtAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901372; x=1797506172;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZflqLS1PJl6XAb+ZkfJswiY+mPWRN42tcJzYuIp/Dp0=;
 b=JKZ923ST9deNlFVy2DP5PWq+p8uxlrvswwf/LWWQzE/AHq3i2FVOxw35dqwngDJLMT
 lmWt2BpriVGMGvp3WQxrZVkSWns4YJ+HfSmOKMXjklD76jUhK7AWsTmJMhkm1cW2DL9a
 /8hvCA7dd2vcfStj8rcYtQ7aX+q/RiyHsPfycN2O0Kzd2KggjZkXDDwVTe/kh53oMUN8
 KZF/GtOJHLa2SHjusp8rnayINx5Y9OkrJfgWlbj1Vz6/UU55lyPAqhF1GnFQzAeOiQXq
 MJlJfq/fuouXLDM44mSIV4MWegzx4eScd+0E4op27xIa213wR+zx+KtK5IHpN4PoZT8O
 EhWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFbQDqNWPF3XYLDiDzxBbJDoWWgcCX5AM2prxp9mvYtHDbIqgOLzpW0qaTB08ji/YINZW2AogInBfk=@buildroot.org
X-Gm-Message-State: APuU4Z8++Su+DIcJqIgNOA1oPLWMjuGLjG44ny0n/TDIpzFcqmuSqFLh
 GsoU1PRvUSeUnklFVJ2Vp1vfHQwgUhiU9e62bfzC31jXsf9DgTXuurvb
X-Gm-Gg: AZFdTZc3/cTpqJIzDbpb9gcdNZ8kPlNTs/yCSjRSbmvlDli8TPltrRyNHZ1u/ccjt3O
 CN8ckJMJd5NFYmRM/69vcU0xLSfuV7oq5bOqQSI/lbBNBG8Eq1MI7u1B+N6w500nAronOjaGvFA
 ozEuXEnI2+If/UTKUPdm4bsHV0TlA7gJjFJY0sgxDZNVJHv7lFjLbNiUr37PKJhbWJccjE9IXIH
 Fztp6L5VUSi12P02cLn3j/anAn+3vqGrBIpzEryOW6kD7jRBelT2HPkAZkJ1QgrPKWGBRComEGx
 0+Q7JwBYHsTRN+gvBwT5XQMls3LE1qzTQvR1uyz8lXCuDSufHggD4Tg3ehfZGNGhJjrcUmKvF2T
 nEyrKGBVnar/svTLDwRPYSzx6zZ3rMzLpuHueU8HkF32H7A1+OaqVdOEBYq3q67nciqSRcgkUSi
 lT0Ou/Rsscud0ciJkN2QFqI3rWx+cjtRA95wIj7iKgnu4y3Y5nwUkQ0eSlQEa0FqJ1lRysh28Xo
 E2AyEwoV8LDcTdvn9E5kngTtqKFS6nXcr9onxH72PvIXdEZQuVv3b/U5XTb4jkz2ybP4OSe3uiX
 F1f7WZPVSaki2Dr3HDxChdzMpuDvqNaEumGndWXW3/Stv+M4VG/x
X-Received: by 2002:a05:600c:8289:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bc0ed28b6emr102682905e9.30.1796901371929; 
 Thu, 10 Dec 2026 03:16:11 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad3975asm38491785e9.3.2026.12.10.03.16.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:16:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org,
 Jean-Paul Etienne <fractalclone@gmail.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 10 Dec 2026 12:16:09 +0100
Message-ID: <20261210111609.1446470-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAOMZO5ABou0qf+ZheZQCEfQsiMwHOu16kMMOkRAOXSEWvcjPww@mail.gmail.com>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <CAOMZO5CCnMK5=7_zxh4QX4ZRocpBkVM5gOqMUzdeMS64msZabQ@mail.gmail.com>
 <CA+TH9V=YS7P4gSGouE8c0ZC0Q6YK9KcijWH7oYL_UKHFj=hk3Q@mail.gmail.com>
 <CAOMZO5ABou0qf+ZheZQCEfQsiMwHOu16kMMOkRAOXSEWvcjPww@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 0/4] Luckfox Pico Mini A and B: new
 defconfigs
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 7, 2026 at 6:11 PM Fabio Estevam <festevam@gmail.com> wrote:

> Yes, the idea is to get feedback on Simon's series in the hope it can
> land in U-Boot mainline.

I sent it today as an RFC v4, rebased on main:

https://patchwork.ozlabs.org/project/uboot/cover/cover.1796900951.git.angelo.compagnucci@gmail.com/

It has Simon's RV1106/RV1103 patches, your two SPI NAND patches that
the Pico Mini B needs to boot from the SPI NAND, and the Pico Mini A.
I left out the RV1103B and Omega4 patches. It stays an RFC until the
RV1106 devicetrees are merged in Linux.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
