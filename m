Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199BB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PfINoUiu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YlpuPUIb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ECED38107C;
	Wed, 23 Dec 2026 21:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8kS7-R1QAwEZ; Wed, 23 Dec 2026 21:51:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1EF5080F59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062664;
	b=oqf2QlqbwFFeNI1k940FL32j6eidtIIni9sXdfNz68T3hEw2wQ/VglMYhJoGu/ihjpSP
	 +8HzSPmQGIMAKtYrb9/A1RmrwFzeR2IeH7vDlqGLjFYM6DG9N6+CxJJpGuDkl+jgQAon6
	 m8Wa0756yEGzG+jDHRkcBb/OIShaoQcEuAzq2FPnrUkQj7RsRBhH+92dwdIEF4AckrlBW
	 uAqTCcTYNxDLDrbRtFULeraEOSpifMmPxyK4ivQcNsReMB9wy2MhQsEOJh6x6ReAh56T/
	 Uug+UQMomJwIFixOEfwN6BpposEZ2zfHEvKyhf9qHfzrlPJ6l0RC3hW8Xe+PziWBm+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=IY50jQqCwkp/xpQzKOrhJIoa4XK+JBCcS/OkEQjkZuk=;
	b=VnwyAn+Dkl6l4tGGze51Y09ndGpm4HUSUnUT64kbOUnQrG7QEkQ8jNIWUZ3/e6nQmCK9
	 Oxyo7llblPf7xrJvd1ZM/Qmv7KY6muNW8pczV/v9IxGwnOocL29xRwbPuNlvc+tOZzIZa
	 jyviORCsECI5cODeI4GUfae17AeSnWSgxSC/uAn9wwao8bS9NZZs7orwMb7Ko4WWDtRJd
	 yNufF8c6EPYZmGTmProRPQd4axeuTwNhUxN519NPufUwyURHuzTZJD1GqapolDasnAJaT
	 /lzC0Pg+ip5OitNCNtliHk5O607kr8djzo0ZSeftTgRWKaaCo2IMY2E2l+PTdnFnCGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062664;
	bh=IY50jQqCwkp/xpQzKOrhJIoa4XK+JBCcS/OkEQjkZuk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PfINoUiuJ6T5B1PPVcjMdVvskAcoor7iHsGHKMOVDYJK7qtukBfrKjVFAAcjWvQxF
	 +1LsxAt5UqrxrtzFvtNUqkZB6wCaFTrn9Po50PsWCQlpGT+MVS82wOCntLvetSTCqb
	 a00iJ+7kfwNX7OEEk9YNb9ZSbRgary8COkZms9xaMFeD6pr5QaXnxdgQkbNLkXnpBF
	 EMJIXVjv7LyfOFr0LKBUVq5JFP4brDtDGeaK9SFcXqypcsEat6C3pS1yAo5XPxezBl
	 wn6C1gPBuZVrg7DPCEJUoCD2YcQpQwSlkbn6cEqiC2o8daZeRwmTrB0NVwMx2TGPNd
	 fxMPiF08Mu65w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1EF5080F59;
	Wed, 23 Dec 2026 21:51:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9725E1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7DF6660AD6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u9MxsNzwkHJ4 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 972B1608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YlpuPUIb
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 972B1608B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:00 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEdxpeiEkTaPgUEexQkXJ; Wed, 23 Dec 2026 22:51:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062660; bh=w6H0yKxIb7hX6JlOBrxOOnTXZ+bg1DLBNts8R7Iv+Dg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YlpuPUIbv5hN5zBZ8hnSg3uwz4HqIp9fUADdaWPxnL5N9YiS8dKgRHzJNobH3xjgJ
 i11YKEh2wTUkNhSfoW9/B51yicr9ngqcPbmp2jKxyuUn5J9EtSrMcxihpUB5T9H1vY
 pcOJ6gYRLwuEQJTGxlVWgCCzh1Y0HGk3Sp1Gu3qBb31SaLN/AE9Ng0Pmf7jyK9ChJR
 qBhJ6YYoAqpwOQJPHg3xxAgPPQo39BZMeF75wqVQoQPqFIEv96g4actoDODHQNKJHY
 gzp1EAkVvUwjB2A/pSgYWazt8s2IPGmGEf4lOyo6icfbiVl91I8TNz0A45jfM5ZNc0
 Xd9UH45Es5i5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <37fef255068496e737e9919f66f774c553c37462.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <37fef255068496e737e9919f66f774c553c37462.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806266021.1821916.13039715291957588167@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:51:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLq1Fkr4W4D0xkES914pr4YsYAi8BPyscT1ou9f+05aaOEvQ42r6gv+DbZRYvqWPyNmx82pm7o5Z2mYHGkehIbRNkPs68mUUVpSnfOrP3zmYtY7sg37S
 V618/CdcusKRI5Tuxa5Vv2Eyt/wqmuf/EtdzY1r5asLjg+OOgtRstU5EJ5wYODXJWQZiFl4Czfk5TuMAvDwjfSLxgj76wjpaKPHFqjFW9UVUoL6t8qbmqwEg
 o+IWpHO3vq0sRtUSXQQ0pCbZNVpy4pWhoFBH5nDEbgU=
Subject: Re: [Buildroot] [PATCH 07/29 v2] package/pulseview: needs some font,
 and fontconfig support in qt5base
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +	select BR2_PACKAGE_QT5BASE_FONTCONFIG

On master, selecting PulseView alone leaves both QT5BASE_FONTCONFIG and
LIBERATION unset. This hunk conflicts with the QT5BASE_GUI selection
added by aff091c39d. I kept both selections locally and verified that
olddefconfig enables Qt fontconfig support and selects Liberation when
PulseView has no other font provider.

> +	select BR2_PACKAGE_SOME_FONT  # runtime

Please keep this selection when rebasing. The Font Awesome case I
reported on 05/29 needs to be addressed on the provider side so
PulseView always has a usable text font. I checked Kconfig only, without
running the GUI.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
