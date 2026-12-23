Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4D4606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OntfR4ef;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UhT4TPxk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0426608B9;
	Wed, 23 Dec 2026 21:50:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kLgOc12LbsHY; Wed, 23 Dec 2026 21:50:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EB5FA60AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062644;
	b=ryaPJWet3suxy+wbOD5eyKy9re4Zb158qYLYGy9daGost68Asi360uIL0KQnrEBSfpYb
	 B3uplhixh09lez49DHZ9yCJwroK5ZwXr5df5prp5no4jiAuUaucpvsc6yy/wCfgLyTmQZ
	 WvYl9uvF3CGguIATAX9h1JytHlYJMOr+1z+A0BvbRlbBfL/6uo+BzndLGBCqJ86wExCAw
	 +nKnhttP/3IihImA2LFikXD3CFoEWkaIYi4l0d5bUjwmjBxFedC9AkULjCOqNntXxLeyY
	 fyAcI/3YzATFMZbrf1oRfd1TwRl8oruaScHhjZkJO6tv5xEcU7j1jrVY763WmRU/N3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=L3bsBnO6UYlXXpc72rOzOMczlTeQ/mKYz0PROdjuwvM=;
	b=X6jTM++Ne7R8SChweI5XWOx0QAR797YCBvbp0UQRfmWBQ0jD/oQnO3P3/EV9yn8NST2m
	 buzsbHc7hbANOU3cWfuojXbpnK59lfIzyQjuwloGTugrWyU168YdIrQPtQ8ROoy94Ahj8
	 VrGJ1yfZynGfiVUwJDBcHksPEuvw/OQU1TTQ/FZqQBKEdh2sxaJpKQI5HZZWlPHJG30Ox
	 IlPOw/dhsTV9w6/i4RhW9PB6XYi6gFr/mFWkKPuZ/SjRA4HYp7lrkIFgEmMJQaL9WEK+D
	 azthEEl62kDfu0NOn0/udxj9fdD6yAohA9bVd7sdmQpsLYArwY/bUT2myeQ8i3KQ7Rw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062644;
	bh=L3bsBnO6UYlXXpc72rOzOMczlTeQ/mKYz0PROdjuwvM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OntfR4efLTCjft52Lj+6tNOce8rxOW8ns4uevDs09uRh2FI8EbHycLXSDW8FiyXE3
	 WYDuJusl/mKEnmy6wKxwTV6dNdjcQkHl4SZvNJNzl0F4HHnjlzzvYKrnIkwSaLEYaG
	 Ake5UmCdBHFfSa+iOAzW7Arh387NJMP2uJ7jlGTmAv8OziUg6yIS7tAXd1A5cPmO59
	 lZSXudhfKPKc/V35hsBhCDXXO07qqh/O4ZUk3p0RxboxCr+SarWa3vPhALhlfRo2OU
	 9Q/Uibu1jl9OLrSEgilIIWSC2QLL/4x/YngyjB+CBuu+SFHlGqFYsxrp4FSMg6hPq9
	 a1sTm9Y7T3/4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB5FA60AD6;
	Wed, 23 Dec 2026 21:50:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9952D2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F430810AA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mgeGyoxqkO-b for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84B6B80F72
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UhT4TPxk
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 84B6B80F72
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:39 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEHxpecmkTaPgUEJxQkVX; Wed, 23 Dec 2026 22:50:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062639; bh=qri1Ius47T5CPQIDFURkp7s4wL1EHjQ9iiooxVn9hfY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UhT4TPxkBvi9aqioXc8sEknDXjhA0MpvRymrOANvaVIw4PPYLjzsb1+199oIisin1
 TDHuiJMZT2Nj3z1R+osWSksZuBGNBlXoIhVi9UBFpkRImcVcwpBWN65zfIa981viME
 SiDsmLogFjm+ybMENJl8j10Mv3+pAC0t3KBzdj2XAbAlXXanM+fB4KpDSTo58giFcU
 S3h/noK7Fgd5Zw/yjUl8ZHDmfGmRm/0vso9eug3Hm9Q7bRCzgkmVfhuTtXIJtS04s8
 JXPMonYUkhIhn8GZg3maUfzGIw1N6/i+VhFfYCZ46GmGlUhox3lb3CW6qaVuDaps4P
 I2iUwp/uyj3uA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <2555fcb808361d46ba3921f470fae37527ce9fb1.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <2555fcb808361d46ba3921f470fae37527ce9fb1.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806263914.1821916.15379494701426071321@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK+32S0c8lVwawQgeBoOSnXkNywh+nixJbUgAUHIwdIXE3PZR40S0+WFhtPajpiMbNnt0rFI4w2WG7acKkjqhIjbYyz8eKuMkuRwxeH2/X24EDch6xnT
 XHJlynvJdcrJjxuPLj91UkebfY8b1FvOXeDoFRTpBz3EMRFrfEkp3nbO+tu0cN1DlVeKjZroMXY+siUlw7GJkk6qtc7L+ergLe3Q3Emy3xLne8kCr7Z1sV41
 w18DB37trnax5cNSC6dMVEDeJbjHncZVQ8SaOTCW4ZI=
Subject: Re: [Buildroot] [PATCH 03/29 v2] package/dejavu: ensure at least
 one typeface is installed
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +	select BR2_PACKAGE_DEJAVU_MONO if !BR2_PACKAGE_DEJAVU_HAS_FONT

I enabled DejaVu and explicitly disabled all five typefaces.
olddefconfig selected Mono and the package installed four DejaVuSansMono
TTF files. With only Sans enabled, Mono stayed off. That covers both the
fallback and a user-selected family.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
