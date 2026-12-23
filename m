Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9216606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nj1wT5Vc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ODQWFPHe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9CD4060AC9;
	Wed, 23 Dec 2026 08:55:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_zp_HlaH8Oe; Wed, 23 Dec 2026 08:55:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A9D08608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016112;
	b=iJF995lugkqztHUu/Q0kN4X/A0yfb7pwrYy3RPl3UTZfezcYqrM8C9PROyMbTTSVS7fV
	 R7MRcvBj7gHAkXGBIh0wMb2mhmlbhxG8o55cuyrArA6gbmWp4hjyNTdePRs9meKwr7dNg
	 d/gAlosUFoA8KwtQ8SJ3GSwezcqzM+ANuH6/NMXZEq2WqogkpEa6dRWpM3Ne5MDAZYzwd
	 OWZZSfuR4rEx7CzQizKeiHCWnKtdv0JGtuyOy/8rH6Qi/8pwH/HZ9XV+XVcSGV4/IdrcZ
	 thc8C4TJy7WWYd7Vm8k2PEfmSIU5PCF2MnH0N0yGGUfnlOrohLGn8zZPKld9ebNarUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016112;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kJ8OlPTikvvj7Gb3Acw492yIGsSuK0W4EW7lX7W0LVc=;
	b=M+tXbTl3dslFbCJje3r7S11iMr5a7H72YpnHsjo5VXvQmmXCW1W2i6+BP17U1kJSNJSN
	 7+ZvKXEXFoop8DfWtd1b0bMMKPAhBpROm7p8c3YB3TEj5wF0xQdycywvmxcbyuVY8TeHV
	 docZ8DfZawHuOhXxS3Ar4GoXRoRM5fPGurqt+Z83DILsxsYKAuCkmco2RBaNIT9EoRFAk
	 u29b3+eK9qSkqXdfNcLHK2L3PxpSvquFCP6Swlm1OmnxgauMqlTyDoUitBsQPxLPBSOgD
	 xxmb3tr8bKnnE493cZwdcazyOr6zD2fdTubzKurvOpfasaenPsHRdvgVcFYatex/R/A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016112;
	bh=kJ8OlPTikvvj7Gb3Acw492yIGsSuK0W4EW7lX7W0LVc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nj1wT5VcCmopF3PpcxD7l370KKf2okWPaB+rsFWwxA63Z8yU7QuVtJm9YjlhWEfrt
	 oj3PSdWUp2N5ntzINa3+PLqVBnTDIrlk2JdRvLtxxkki9vVaZFRovyhnZ+uY4Jto6L
	 OeUr3QLozddD12oi3X18HXH7+Otk+T+LOcak3AWFT4/oY3NJC/fWfQUUqJBjjeJfbM
	 S0iYbXzWPwDceMzihANV/WQTRs2WTx2f43tGJWiaGDo6xTs3CD6scGcJXVuiWWAMk8
	 lHXNN0HU7GnHhDkt0bAziukejWT/4FHd0sus6CZvr7pAJYvv5XusimxQkFGHbdDbBY
	 wPkEHYL+zjHOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9D08608D2;
	Wed, 23 Dec 2026 08:55:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A0C02F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 70209402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWKIYXcxousr for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9FABE402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ODQWFPHe
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9FABE402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:08 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7ox4WYN6VShgI7oxh85z; Wed, 23 Dec 2026 09:55:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016108; bh=V2gt6z0vDTACkihY3GQZhMuvwwrjmmMJ7mdvfyXK50k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ODQWFPHebq/YAqdrwgGdAYKAXS85wd/Rtk0rbbpxVcnvN4MJw+GiKLVBx1OdlcB5N
 KJVwSfvn3afDBvLRRxDWwFh9ZVqSg0ZUO8uTlopqYCw9rqq413nha4k/5Igxz4jSuM
 UkVduidSQKhg01UuoT6Nf2GwnLpahe4P+WebY1lU9Jw0JxkOfixc3wIO/eb6CRe66M
 2kKt64NnpIeYz2XGcJyKpm78fgDE48jk4WILMSXARzmDMS95Q7LJP62T9mOoT16piX
 o+vVi6jfZX4ZCDbGH9J4eaubeYGPzegSwAT/mR+xIXlVI9kO0DOWRCQg2ZFSWSsLy6
 kIeplR+pYHhEQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:07 +0100
Message-ID: <179801602209.3730859.9165300899265527685@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260530170343.19119-3-chakrabortyshubham66@gmail.com>
References: <20260530170343.19119-1-chakrabortyshubham66@gmail.com>
 <20260530170343.19119-3-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCcR6pTeBsInsoEmgmJ7IGbf58BSdU9pzLZodB4ITnTPP8i4no3QGmI6lhGTohHZgWZFg60/GWLxlXXRUL2q+xN4X2GnQi1uiN+lrFivmBu22EdLDE2u
 ViEV7U7h1eSvTyQg34xZy8RMH/617aaa1dTdro5KO8I0kSNlJ5QMWCz5Vfx9KBZG8X04mMkluLq0OE+kzqIMNQoEBdoDVGIBjjqijB1/k5spd80jFedjIzbV
 6O7NkBJNltEMiiN1GHKtwNnPLXimHRVwESbImD2CItM=
Subject: Re: [Buildroot] [PATCH 2/2] package/libzlib: always include errno.h
 on non-Windows-CE platforms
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> ++#  include <errno.h>
> + #  ifndef NO_STRERROR
> +-#    include <errno.h>

Master moved to zlib 1.4 in b6004b205f. I checked gzguts.h and line 133
already includes errno.h before the NO_STRERROR guard. With both patches
applied, make libzlib stopped at 0002 with "Reversed (or previously
applied) patch detected". Please drop this patch from the next revision.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
