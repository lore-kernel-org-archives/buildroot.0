Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B566606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JZBNFtyn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=j5Dluh50
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 08DB38110E;
	Sat, 26 Dec 2026 14:09:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 03RrDMitw-_A; Sat, 26 Dec 2026 14:09:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0FE4D810EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294150;
	b=jxrwIfH6lZA6vdouFhF17pTZ3kPB0HQko9JtlH3LpW6b1XNAEXPfQT4iD2TpSdgL03vW
	 wLQKL8pHTlcsyCydn1iTCvZ24xyzXln+111SyC2Zn9bY95DyLqLqJuBwbhsAE20Y1tu5C
	 9EH1r26tojhY95S1pD5JwicfiziTlv0M03EkXogurPtBI4P9pF82DlLf8rBakp/AOKTj3
	 Gcu3X3sn5Hz3Z7AdY7KJfrmqcq4vgNQwBHJ6/mE9ObSQZW+x8cfhoMoq9RryqayJS2TrP
	 /3uoyG8E6BpIlfaR7PQ+r66dVV/0S0zSaURnXd7T8lE8tOodNkEixMif1CT7olh2T/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qpnva27U3wZWZRaL6AxhKnRcSiIh8nvuY4xLJlIoOvI=;
	b=GhZONf0mEUJA35gfULkQg7TKP1vm4Lkbwfh8JzKQaEbKugtkLVjxsTOVhK1KES7OUgpl
	 fAV3CS4JjzMXfiaQOP2V6BKM4ODrjOB4KW8GWyJqIL4qx2xcRjHdWDqWuAsHyDdSJuEQ/
	 blkSrOCiv6hqIIcNqZeAPkSW2NLgFMXfPmjzMudAtuBppT8Nia8wMpFmLdzNntXDP3rGf
	 9gSlqRpr4rVWg69jP9DOdYyPqKh2XqSik+hDyimJeLbGopt3v8zJsYsYk8+ws+P3dxKsi
	 8NZdHfaBmo0rLgAaLVZU0gnrj4xBVNwr0DCF7RKRtG0IYzDGLnih25qqGzj/8KKbjRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294150;
	bh=qpnva27U3wZWZRaL6AxhKnRcSiIh8nvuY4xLJlIoOvI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JZBNFtynyDxcsdJ4dnEUGnhI6sTFoSw2oUW3UzfgWno2L3To0UPXZK7a5lw/7VncX
	 f1zuXYaVtoOpx0ywqp3rDueZTdJc5vdMTy+WkzCG5RqrXDAcTIcZzD3EvA82u3IveY
	 bmZi7DlD9x81mqPnjLJgQkZallALZsjIFhM2SRaUBQOTHndxRR3IUcbPXWBYyNGG+k
	 U029sadOah0OG97Of8cBzsftE9rVYyjFBfb/gSyhm9Hv0mKx1O4IiFXMKl50PzqlQ6
	 hYu8US1ova8tEv0XKbtoZJ4jXpCtR1ELqKGFacM/7JvmKr3IOZrS4g1jpi4bddcCz9
	 sdwkFOVrexP2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0FE4D810EE;
	Sat, 26 Dec 2026 14:09:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 220372F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0850440642
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8rlLIWOk3MhV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:09:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0B17640B09
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=j5Dluh50
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B17640B09
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSSCxFVxFbYILhSSFxh2lC; Sat, 26 Dec 2026 15:09:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294143; bh=7rnSUdGQ7u75Gsjad8YPuu3LxNBhJO6g4lYhSf++r18=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=j5Dluh5005ZMJtYQUwsKeCUl0UA7zg3Es0qC+9BiJ5M+5yR6xJ/rIcSAgbfVBBNup
 L9ZZ19lOEcnIWGBRQmnkOFfTWQFnQfXr0f6Rfxr7dLeuTmIsE6u9fEHZHNOOTxeZG5
 7waJ+7BcmbjyGXJybrn1+nibUzvGaGM4ajnXreLDaZ8PgKFzf0zi7fE6J0aApgsRzq
 Bvd4C2qiaYXZyH3a3r+9FxI7bw1e0dqitu1cJdt6A/QpX4f8LWctkN3rFBdEAYeL/K
 TWEGoFe5er/nFUhwtmMpNo9Um17Ku8ks6OSt9JGDM+WNL0qBPpVAVC8WZMLW/akRpZ
 57oXJPlnB7aBg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: pieterjanca@gmail.com
Cc: buildroot@buildroot.org, p.camerlynck@televic.com, a.hallaert@televic.com
In-Reply-To: <20261109131434.545635-1-pieterjanca@gmail.com>
References: <20261109131434.545635-1-pieterjanca@gmail.com>
Date: Sat, 26 Dec 2026 15:09:03 +0100
Message-ID: <179829414354.3279625.1832225557378690391@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCIJQ4BgW9GJx276JPtzR4DZ7fNl408izLhWAHod30YcH7WPO2uznm8C/wupzBAFSNRISA7d3tTTB+aOKxwCMuMPNTB3TVRRdpl8GWIIfnfI8kPG8PZp
 CAm8c09W6Pw+/6XPp30Nfr/TR2KLyQ4Xu/4DmzdJtyCfaSzB41J3i3dnVjcWRvbIVB5O45g4JjMSSRID/C9EtxoQZVa1qmllcZ5L+98gualGxq5vRsTS/Q0k
 T0XDrbLBJkuTwyHuE7vyY7EVUlo95LaDiJhGqC0RykFqfcS9FqlJqxe14PpwwtKn5s1LQsxmNilDEHIl+b8oGy9aTwjvgcdAfLSDXsQJOqxIkY1jY9vhFUsS
 Z32hM2dJ
Subject: Re: [Buildroot] [PATCH] package/zeromq: fix libsodium support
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

Hi Pieterjan,

> -ZEROMQ_CONF_OPTS += --with-libsodium="$(STAGING_DIR)/usr"

I built ZeroMQ 4.3.5 on x86-64 glibc with libsodium selected and ran a
small program against the target libraries. Before the change
zmq_has("curve") returned 0. With the patch it returned 1, libzmq needed
libsodium.so.26 and zmq_curve_keypair succeeded. I rebuilt ZeroMQ with
the libsodium option off and got 0 again.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
