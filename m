Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C410B606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 16:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TwfnkV2R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fN8hy9/6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93CB480F9F;
	Tue,  8 Dec 2026 16:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k99kp2Jm1xKQ; Tue,  8 Dec 2026 16:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2713D80D32
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796747724;
	b=n8lVNjjYFQsjdppXs6hIoWnyQuwfZ3VdUMlI815DVLJX2rercj8HZ/mFKOFiewi/ZXTY
	 wnzqEPeqfC3B1Joi/gDisFC+WDTSFDMCJrXGDgpM5bpkaxGz7AWytl3lB2IxjBPjb2Stc
	 NhnFaTr3hHwFqxOuTxOzeXz8sNTRgvnfGRSLbFeCkm/ebajBEvWcXSojt4fu4iJwHc6Nx
	 YADj+ocWMKUgBSsmSLWbfQwq4gthAVSxH8dP4jXtHY2u4Fr+gSBQP5LqwkK1qt4Vb8eTS
	 sItz18cNTbBBHzUXzdPlEuz1Gi5nTzzDNwk+Nl8tVe45M2ICJV9I58zQvi1GfOHSfiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mD+wT/CxiGBVioPolIH77QRvrgo1PLsLGD6pF+J3CuM=;
	b=CUUaDKjmCbsHPPRVGA3BT4VSvbb61xMk9UT8B0AQvS1HUfC8AfD1H038XF/+z7sp0D+X
	 FZz78r+GkawIlpjPRs4HBvy6hAAchMCVubELpAdq6DWZb18NROca5wU+XEmJkEMv9S41Z
	 eIS9r1oXy7XKcYtlZaRFkh7jzlEjRugU8tKcLYpFScShZF8z8m3aEg0U6fh4R2+W0o+4s
	 xOsnXdlUWKhGx4nd9bPgCgI7GTQyTD+dP3ZjSkGmtagAFyv8s8eVTNW/vH4m4ovAPJp0E
	 9t1MDZ7u29NTOD9fwsWY9CMHCckZPWgCNQVA2ZLQ+qO58jBI/7lYexmxcmjGhFSUaCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796747724;
	bh=mD+wT/CxiGBVioPolIH77QRvrgo1PLsLGD6pF+J3CuM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TwfnkV2R+3c6jxwDzLMyeGZqihjfIxLilbmpGfcGUO12R7Xh6oLnRrNMbN61fOdbY
	 u4ATUzpN6ny6a5tAWv0ZhEBnXN94Ns11y+E4NLmXnAO41Lrqt7ULPy1KQPRL//YIko
	 iElrFmhpfYwsQbHl2m16w3aaANphUSYKU6F/J2+wl1dWvA1O/vC7R4BJzDDHXKE6xG
	 gm6wn0Ga0Qlh3fPWk1HUehkvPr22XRpv0oLJR1X1jrGbAgXdUY7CEw2SetJcu99zdM
	 1ELxjG4p/7FdAZmnG+dtpczeBgmuAz58DA6I4DZBu1kqloj2JfzikXekLQQKVIRsEj
	 pLBuK5GeuL/kQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2713D80D32;
	Tue,  8 Dec 2026 16:35:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 70F01317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:35:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 56FC7403FB
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:35:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id petjronmnOl6 for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 16:35:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F7E9403CE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=fN8hy9/6
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2F7E9403CE
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:35:20 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so44175f8f.1
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 08:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796747719; x=1797352519; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V76F67RWlpPEcehKw3KASkVD3oC5djGWDXbqFw2IfiE=;
 b=fN8hy9/6szHfYqjshM3bwLJWl/V+ZZyzvLi/g1dwyQJty1411DApycBWWjCjuNVbtL
 p8qU/ibKBEVKVJXSC5cafzSBMXGVuHr4v5NuE6fmjOachL+6Dt/m93FKqXxO9a3Tn+hT
 QC+AKBqmCbEBH5yHhm4niNlRx67SXbtlgb5FsQDPCJkSc8qQxy8AU+EA/s+8D0snTkvp
 F4tGA4k1kXVOohcuSBHv8/O9Na9LSl1lm+tUDS9JBgDXJTJWjPBDdQJKlMO+dCE6mKer
 8pxf58V3k2KjS+9s8t8xTS3XyrB2v8H7XC1ysyXkUzte77dG05Kw+6OxnJ+IASBKCFsc
 E7YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747719; x=1797352519;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V76F67RWlpPEcehKw3KASkVD3oC5djGWDXbqFw2IfiE=;
 b=MX3v9W1K9wMILFx3YsWdzX3TUzW2bmsUMwI1DWO9ibREnjRhEubRbtafMCu+FzXVjW
 brQRqjbHTxFNIjmfsJlxkAFvibcYt2VtL2j8/4tUFJCvSDCq5UUMruKMrZXdOqNzUmP9
 vlenVFWjehFDJxbzgaJXDCxhmWBU7N3QmJBuIdYz9CMAmBG/hS24rF1jcUEwVgT6LWvF
 oxWZgHrq1ZEtCEpgryuuWlHjExbOFZUQE2040LsfVUwmZHt9wycEO3FmLOgse/W1PI9u
 JcWgtp2PfMIDHm99aWCxBCvRudxjc7+Gld62kgXn9EN/AmVfbESAVdj0T3WiVs/djbjh
 s47Q==
X-Gm-Message-State: AB4q+uHBbaZh8UWQURFvt5zuRuoN/47G77V70DaBNfp6o6OWxr6VXIEy
 AYYriG8MpfzEkk9Mz0cVNIZ2gYsRW9qISvZ+XmV872tcPKg1hTxpLO9/HfMXNbR6vlQ=
X-Gm-Gg: AZFdTZeWoUvZxDp7YaqMy4WjyxVyRMJq5HhxSc7GCU8GM8blQOWdfbWR0OzLYiH5mJo
 Sc4NfIP2T9vwqvbo2AD035aHkWIF4bNUgd+RKTLY+U0M4I7P0GgRyFvGHDeurs7+jn9s/lfhQyY
 qeEaZL3trEsUatmrT5A1C9XHCI7yuIm4zE1MONwtIhgEBU4M98Wb0gjXlE0DS/2tqfrk7Msm2Wf
 pc4IQBg+/tRMAr0XdB6J0A6hVG+YtRQQWDo0zY/aDL9/LQaKjGNsHe+l53f8m/ZrGz3ZNDwHJjM
 MFltDxpmSMd8IKV9fFSedLDe715HOJixMPWNFqOkECJ8GMo9deM4ymc4R3KHbHNskv0nP5eMjQ9
 o8un9Ew4GCU64R9HBSRP98SaE++6zXLdyXObOeiFoxkIGTemxPZYLhzubd8kt6RuL/OYuRN8XQ+
 WzG2SdEbMbTIhevmVD9gwCE7p/E+SHWrU3oUfXfIzAs37cdN6Vvehx1sZzUY3G6xkSNQdE/C3G3
 FU1i+f8SmKv5aN5XJAOpb7XseabY8JBnpDHgmJup+kOct1snZZ8F6HnWYsX3yClox4RNNVIpsue
 cc7lesvFv0vpfnFMfsJ/iuobQCl3jAFfGzIlK8Oe8prApv8qRo8=
X-Received: by 2002:a05:6000:2f88:b0:4c4:64b0:9378 with SMTP id
 ffacd0b85a97d-4d1ec729349mr32502049f8f.56.1796747718584; 
 Tue, 08 Dec 2026 08:35:18 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c20sm147390f8f.6.2026.12.08.08.35.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:35:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Jean-Paul Etienne <fractalclone@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue,  8 Dec 2026 17:35:16 +0100
Message-ID: <20261208163516.2496014-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208-rock-pi-4b-v4-1-903547f4c575@gmail.com>
References: <20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com>
 <20261208-rock-pi-4b-v4-1-903547f4c575@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v4 1/3] package/rockchip-rkdeveloptool: new
 host package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Paul,

Thanks for v4. All my v3 remarks are addressed but one, see below.
It builds fine here.

On 08/12/26 15:02, Jean-Paul Etienne wrote:
> rkdeveloptool is an open-source command-line tool
> used to communicate with Rockchip devices over USB
> for flashing firmware, reading and writing flash storage
> and debugging.
>
> Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
> ---

The changelog is missing. The manual asks for one in each patch,
below the "---" line [1]. The cover letter only says "account for
comments from Angelo Compagnucci", which does not tell what changed.
For example:

Changes v3 -> v4:
  - use the github helper  (suggested by Angelo)
  - license is GPL-2.0+  (suggested by Angelo)
  - depend on host gcc >= 4.9 for host-libusb  (suggested by Angelo)
  - add the trailing slash in DEVELOPERS  (suggested by Angelo)
  - reword the help text  (suggested by Angelo)
  - explain why autoreconf is needed  (suggested by Angelo)

The same goes for patches 2/3 and 3/3: their v3 changes are only in
the cover letter.

[...]

> +config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
> +	bool "host rockchip-rkdeveloptool"
> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # host-libusb

This is the target toolchain version. host-libusb needs the host
gcc, so this should be:

	depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-libusb

It also matches your comment below, which already uses
BR2_HOST_GCC_AT_LEAST_4_9.

> +comment "host rockchip-rkdeveloptool needs a toolchain w/ host gcc >= 4.9"
> +	depends on !BR2_HOST_GCC_AT_LEAST_4_9

[...]

[1] https://buildroot.org/downloads/manual/manual.html#_patch_revision_changelog

Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20261208-rock-pi-4b-v4-1-903547f4c575@gmail.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
