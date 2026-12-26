Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDE2606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lDahQ5Uz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OVECRBCH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA2BA80DE7;
	Sat, 26 Dec 2026 14:05:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eTzNr7e14HlL; Sat, 26 Dec 2026 14:05:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E5E4880D86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293919;
	b=efYNbpK6tFoO6bAwhQgT+gvTtRFHLUZ+HpFpOXLzw2cXuBiWpdaSMbenbMJE8cBjzVrU
	 n3ayQvz2gtgdIQuBBmJocmTbfN3Y1Eo64tW1KCWE7M2D2UuCnq9IEgG5oT0q5OJgrPSXP
	 Yzyu9UxGHFwcsKP7uTtdxLbaJHI1rSoVRhBDuftjcS8YI/QkElcxITqugWiM0f8tTRQz6
	 AfnG99FemQlyNrwA9TIdQIeLIDlyMwIQwgLBMVSymPsnTl75eCteDpMr53PWbA2V1x2Ty
	 FQQDQ16uzFon7e0y4SwCyZ7ppf15sbcxkg8Cin0W0t9PkCueeRRlFdkvHI4Yi8qA7xQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MR81kkxCeZ52OIGqTcFi/rgQKaFik2uJrp/96iMkn90=;
	b=fNjJCHb0gao0dRajsJU2LrCjx6Qxx0JuQyIL/wWKnlgq25IMNjqHoDm4SkD+7V5l+fEF
	 kDeV2wCc6yiYM8dN72lDOc5J+CZ4jYgdsrlGWe99U5xCgJ9JAWijsZCVFMA0ZClijVCRh
	 hyeO/TYWr55Rak/DMfsiHIVFVF1leU798ylQ+a4fGL9dKIJOLQ9YkBEKPoIsN5ItJbNGh
	 k5L63IkVzsTPgpnDVLvs8Yi1liLiVWWsHl72aQOo+pZqgMtcrEGE5DJyYStCb1X4rJAh8
	 IgfmKXQTuEMMM29+jOHYmOF7dEQVEopzDQkoF2Q+e6NuBCoci8SKAkybgZ1iRWfqRhw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293919;
	bh=MR81kkxCeZ52OIGqTcFi/rgQKaFik2uJrp/96iMkn90=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lDahQ5UzRjTVhYI29cUifj1wdMermVPThCh1C4jVFnHM+aHwew9cmj7TVzdSf5W1P
	 novHndXkABhKrKojAQwSOHV+0j6iRQUxe99gPtNK6oXZFcFGg9wzCZPPV89vGTQxDG
	 XYyS+J77SnyGIj4N++DEDG1gwV+vYKhfNzjqdqQJVL/YMOcpCTorFo/Ihil0SQPZ0P
	 fCNVzH/hWd/VRWYsBcex/HoR0LOShcHtKnqwxLdydxd6RKCWToBrrwVUJPqMZ3pFON
	 7oRLKdthYZVIWgWDB11BQ1Us680nxTRuh2zPlWxXPGIltV4S1CdNqfy36rxIX4AyNx
	 uNymru3QMljVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5E4880D86;
	Sat, 26 Dec 2026 14:05:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F00A61A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D691160606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7nRMZRc_mNED for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:05:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1085060602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OVECRBCH
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1085060602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:16 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSOax7WDQct6mhSOaxIJHx; Sat, 26 Dec 2026 15:05:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293916; bh=EzN4IFEh2lsf76oPr76toeCatJWoaYY60hJDs5YoBrI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OVECRBCHo+aUewyvLOp+wGDDuJ7dfnSLeQo/DcNQmPW9ykV4dkbLhSo8Tr+2nKNJM
 NqBZv1ibmJ45y4HhxaQjsrrPyp/ckFrd5+wWM/6vppIeIul9CszbgohQYMi7symloq
 35Wy/Z93TgGp2gRMMrdty7i8xG0/IyHgym2Au00yOcQXVShKdoC5hzNrw2cU3LWpQX
 A7KUmU6v3u4kiJ8fz3U63hxg6EwGHBmr6d6VeDuQlFm9TteDo45McQiw1AH/hY4Gaq
 tP20PQqLcM79n/DKsjQCgKBCkbvz7SMliabX5lxfN9b/lBTp4iL4BLDC6qGLHhQbN6
 pPL3WCdGGvB4g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-7-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-7-angelo.compagnucci@gmail.com>
Message-ID: <179829391669.2885404.15322840758503856940@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:05:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGkeMnNpkPJpZFayjlB97ADeei0iZpUitqq5NVcNL7abrrvbcNQNYVfmuhzwZW4GOV7dIJTPnIYlsTLrsk8fLhB9vrga9FreLzBWqHCPfRq2dtZx5ady
 GdaZLwn48wyNaRrTDk8g7WFYHf+wbYzYkkEc48thlJsJXg4HQ8oOwpAHv9sWoSPNfpAk3L0wTDo0TVK/BWvvwSAT6IOTd/oRfkavI9RPhUUUEXjMD5uoelRc
 0415BN7tQ16kR4bYHSWI0N5CiFGB9d+uuOH9jEZLHt8zWhxOR6vPg/Rc21YMYup3
Subject: Re: [Buildroot] [PATCH v4 06/15] package/usbip: fix the configure
 options variable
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +USBIP_CONF_OPTS = --without-tcp-wrappers

I checked the generated configure run for usbip 6.12.6. It now
reports no for TCP wrappers and skips the hosts_access probe.
HAVE_LIBWRAP is undefined in config.h and usbipd has no direct
dependency on libwrap.

I repeated configure with a dummy libwrap exporting hosts_access.
The default probe set HAVE_LIBWRAP to 1. With the new option it
stayed undefined.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
