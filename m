Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA11D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pAzZsbU9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JL9XI9la
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 923306065F;
	Fri, 25 Dec 2026 14:34:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1gOhfg3rlKCy; Fri, 25 Dec 2026 14:34:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AD3096064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209263;
	b=brBfXE1LQVrfEZBroNlITzch+gTrEp+lMOSNOAtVZR+btalaTim9noMDL3f8IGmKbxTM
	 RH9VtbYapkPC9Kwux5oy6I5XPNUmdDKytt1/SwBNd9jheti/VexoGnpkxQGmTi+f+QL+Y
	 rfKQmbbWdagAEb9E7YXFozn7DebcHZSAcKxhx7z0+2VOX2IyVnu2r7cU/UxoUJwLBY1Eo
	 SI4NAckJwSZRhA81m0sDR1qOa/hRw+DyUTbVg2tpTl1vPsn8Q41QdTt40lH+zjZNDQhW1
	 IuNrD22eHjaSZW89ug+DLnHhwRf9/3ZzTaIPBqXw6FYbeduz1kUZd/6T5+AMHVg2Q1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209263;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:In-Reply-To:References:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yDFRla5kQMn7x9V55eUxjE/GXhebUvxHN+SAXAXs9zw=;
	b=DVQzper3HISZVkghdokM5hS9nV6bZV9NdJ5GSxInV2rbOsRwwWyXL3GPjBvjhvMbnOCP
	 gedEKosiw21zSpOHw2jeb0UgBssEuoXlAIVTVsMSADhVkQLfvPBaYt2Bct2vJv4OuX5j3
	 jZDCnMmRKnr347PhDiQ1iOwM85rO1lDhAmhxiuIDs9OxVyl6lr3h/I/xF5xGlRVFfZy+x
	 fa92rkRFVK+ttXOytd7eP9qNaUFro9yieA5Fxrg7L5zzxVZc52VWCkKPAcDK3eWI0h9/r
	 Esd2nn5qQM118vmHMNja8Z/mleptC8hxy110v7nMduUq1joKG5XMbu1XIQrx6S3W8/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JL9XI9la;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209263;
	bh=yDFRla5kQMn7x9V55eUxjE/GXhebUvxHN+SAXAXs9zw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pAzZsbU9eAGYJQ8xOIX/baTikZy3rTtGWpFetoQcJD/0qE/y/SNMYbEa6q5v7aRwJ
	 HyslHGzYfHQ/JnhOEkPAqF/9PL9nC+pCZtiJdctcBqBKVTGyrtLg6kSuFeA4DgHF3K
	 mPfc098raVvsvh77dkQfassJ7Qbv0Mv6BkGRT944LUB2BhzhBDKciobLtwOdiBo/89
	 UrIJ8S/bq5O0kIgq/VqjyyFMORNeNU6q0JCFvljp3qqNAN1eOnTBJZB3ZLPHlf+SI+
	 S4Z1WCc4YYN5YktPQL5xlfUWDqi7LhzuJkdMdInuqibW3ekmAtlXHQfqUaGEK86ViD
	 2w3/tgxdXrxbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD3096064E;
	Fri, 25 Dec 2026 14:34:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72F3B266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:34:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 587866064E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:34:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zb1NigsjPlPs for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A50EA6064A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JL9XI9la
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com
 [IPv6:2607:f8b0:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A50EA6064A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:34:21 +0000 (UTC)
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so3208774b3a.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 06:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798209261; x=1798814061; darn=buildroot.org;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Hb1QEQK7f+EL1PgbmAgBvaAmLm2gbNfo6rjJYHqW1vo=;
 b=JL9XI9lakdgXXduayow5N+jOR7/FCuBbUx8pM7trXq9HXTMDsbhjx9MZcle7uk9Slk
 iJCAbct4A64OR4am8fsxF8dAU/NdALzpW7OH2xwmjvb+xwjvpGiH01gzhWtuS2N9OdlK
 BA7cIEGEUoOOaoBWBUBxBjJw63eeoHeMxSZiqSR46+xPI5Y+a7wlykIZwT5ooDPOBmy8
 fDz05DmCs5uT1xb3koZF4ztGG0IMNMI7Z9qBzVYyjgjH3keX52twI6290qCSIv68p00l
 AI1PmW3924LZ/lWY/07yF9PYS8xX6ae1OU6zw7os1et6oed4yattoZbLVCtEmkFMmr/f
 WmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798209261; x=1798814061;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hb1QEQK7f+EL1PgbmAgBvaAmLm2gbNfo6rjJYHqW1vo=;
 b=mfIujSsvOhK4DNeROI1TxPdyG2YS5okywBpPkWV2TtbpvhprlgBPgLOwAEaYSdB/gM
 JOpaV17bdHjXr34a/8GbUspjMyrryE33RS9m1n/IISLa3tbxXcUJS8QWFL1RdNKwLAeB
 sLe9ibzeOOjOfGFzataM1ZOaitG7CfKFa6ox0IZntR7vXnfQG/btr4K7De3YxS9bnx2u
 Lj982zpUAfZDdLxuuFhFK32az1SfX8Ldbr0mRXo3e6jS9cJsobHQvWU1jszm5shuKeWY
 CmaXr2WNxVw72kNNafWeUCklP/ieZ5Gu50UZtKsltPnBU0bGxGFNpuRi+sOPjxhq3M6q
 Hcxw==
X-Gm-Message-State: AB4q+uFI4Au6loFHn2jzGyuHVxVxODWn5qxAIfwnZYi/np9YBJLWon8O
 1QEu5Mqek8tu+5ugoJ8MKDUfjD7GMkULQd9DIFOigVe9NH6wCvedGQIJcVfGmpFP4do=
X-Gm-Gg: AZFdTZeLmSEU/OkzL/qVUJ0m4tFhipnkMwPLQCEsfu77VwROvLVnJ5CYfy3oIms8FAB
 WLV9K3QMDS7o/W8BgA7ViO/Cmk/v+qMnFRuia00UnWTE/5Bs8HXgX1YlKMeVk+/WYwcZTMfIV+o
 oKF9OFkYf6amIpZAR3di7jBrglCB8eUvOgsBcczTz0FLc2H1xYi32SI9rq/G9SHK6PrzgDMYun6
 OKy3qiOsoqctVhw5yboCfdTh958/AKicrT2w/eHtb0yJOm/c31eRJ8PDcePwQ1imIr4iTnWwL9H
 Eu8jOhux5jWuVRHkvZ1IgeDSIKjL2nvokMzIoiHFy4AXvfrC7i1xe09vOztM3OEm7J1wcTu3vP3
 canfPxG3iAxRbG2IWTGtpApTV8DzUExhme2VND8xD6DvfcT2mopnA4F8c2dItdCRwlMMilbBvCx
 pOavdRib637ViUwTRZVIHtnjDjgtcHtT+k91EXSqkRmlC29x26RYi5NvPXWrq4hQO4xO0JR5om/
 ODl37KoR3x9V8pCs7GY6HaL7YHKE5HUx8LUnrj45vSkYvXd0HuXcZ9rDXg/ofID/JCTz3SKFEns
 3KoNJlpC9UOTP/Et4Xm3yrYTleq1bQc2lDjW55mpmLtl9krfOs8=
X-Received: by 2002:a17:90b:1809:b0:3bb:8c11:c7cd with SMTP id
 98e67ed59e1d1-3bbbb5beaf3mr9950874a91.37.1798209260493; 
 Fri, 25 Dec 2026 06:34:20 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm28689344a91.5.2026.12.25.06.34.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:34:20 -0800 (PST)
Date: Fri, 25 Dec 2026 22:34:16 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Cc: thomas.petazzoni@bootlin.com
Message-ID: <ay5-6HiCmT2my4J-@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay54Sh7OYyeaADDb@windsurf>
References: <ay5jbRv2cZc4CZ01@example.org> <ay54Sh7OYyeaADDb@windsurf>
Subject: Re: [Buildroot] [PATCH] package/xterm: Fix tgetent cross-compile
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

Thanks for the review. Sending v2 separately.

On Fri, Dec 25, 2026 at 03:10:56 PM +0100, Thomas Petazzoni wrote:
> Thanks for the patch. However, we need more details. Which Buildroot
> version?

Buildroot master at ad50853697.

> Also, since when does the problem exist?

The cf_cv_lib_tgetent probe is a run-test and has never been able to
execute when cross-compiling. It became visible with ncurses 6.6: since
commit 6f7da754ef ("package: ncurses: enable termlib by default"), the
tgetent symbols live in the separate termlib/tinfo library, so xterm
ends up linked without it and resize fails with
"undefined reference to `tgetent'".

I also added these details to the v2 commit message.

> We normally prefer using backticks, i.e:
>
>  `$(PKG_CONFIG_HOST_BINARY) ...`

Fixed in v2, thanks.

> However, shouldn't this problem be fixed in xterm's configure.in
> directly? Not clear whether the test really needs to use
> AC_RUN_IFELSE() or not.

Yes, I think we can get rid of AC_RUN_IFELSE in xterm's configure.in.

For Buildroot, I thought presetting cf_cv_lib_tgetent in _CONF_ENV
was simpler than carrying a patch to configure.in.

Best regards,
Jeffy Chen
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
