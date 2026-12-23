Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72D9606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ixpknuQQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SOrTO2Cd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8786C40B10;
	Wed, 23 Dec 2026 14:11:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dTHiAOz-Wibm; Wed, 23 Dec 2026 14:11:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 80B4040B26
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035073;
	b=KpMmVJoCtU8m7txi1+39S6C0JKAddi5P2lZOlh0BwxSzXrCrhukQg4tpOYObKGnLWtUR
	 yoeTSOyGF0sSwLIo6rx1Mor68THgu6OFZKGoeD8oeaQvRMO1Papx1fICAj7ma7Zz/hOKb
	 esauWrXg6z9755TGtSwDa1GFgYKpbkJBdDzai656+U/LpKYyG59BIJTa5648X5sLkssIQ
	 Bm9VFSAXOPi8Zuv+shtIiFdJGGvTuOMcf1cFTr7CDpslb3t1l+x/zvJbfbdhb1+31Hm22
	 1/LsJfSRpm6CxCmZzZaU7eFFL1s4dUvO0INvwvvQXGtsZfIj4EcH+ZwX8KhmRHX7eRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fAVJGiXol8rEXkyQAnY2Tz1YyKWxAMK5vHzAvmjtzcg=;
	b=J0SbBdjG1mqCgJgKIcvQw7Ekzmff2EH7QbFr8n2BUxvYr83YQ2MLNnkCCw6OEDNjQujX
	 VCPb0m2mjPU4x//uzeCi4P9hmSMV4mrWpLUqBCSORb0+mhbRKmkEskA0kAT7k1vQMdQwE
	 DlVHQaxB6B2+z+UoSudEaG45cOYw/JUhnKoVY0259/Z1HQTsznTyGDBYR70mo04NdzH11
	 qWHvw0OaOC20/As0SKO0e+DYOyGAlOxEoNR1X59VswCdLlkLc+QT9wWcRP/JB8iEF/e7q
	 b6LiOPP6aRWPBbFPd55ka/3v0ZyD1UEA5RofH3DVNJJrN5+T0KY4S525b3oj7UPEbpw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035073;
	bh=fAVJGiXol8rEXkyQAnY2Tz1YyKWxAMK5vHzAvmjtzcg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ixpknuQQyAMbRxRXQITksfACowpTAIjGwfSjCvGKJ0ao3Zwe7e4hKfRxAX5CADoyp
	 8IHMMgED6ofhcjWtBwKkAxKtJwmfFEQv1JCRGWZqYJsJKLkH4xBk1THQVBETFVudma
	 V5x/Lpotb11rLig34uHLVlIcfbcKxVuJIw1nZa57Yzt5eOBqjPy1jBvSkBnhLtzSRB
	 GcDkq/LjFRjfEAPc/aUf0jtLcNoFY3RQPOYZnctQuG0q/6duDV2Cotsb0VUW5yFA8N
	 KE4lNvLIaWpeaedKrls2MS4XuNtEsn6TuUBzpzVIvqNZxlXX0+onM7wwbdLTc4ptKv
	 tAugeSVWvJuyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80B4040B26;
	Wed, 23 Dec 2026 14:11:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF084330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D4B1E403DE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GZ-7BkV5K1Jn for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:11:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 04B9440198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SOrTO2Cd
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 04B9440198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3exWktnV5J9gN3exGksl; Wed, 23 Dec 2026 15:11:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035070; bh=/psyp1/kqD/O2AfBhCfWzhnZzNXSszKQo8u/bWIgVxA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SOrTO2CdPvofpKxPI6pWfJ8RIZohunGnyoFF/S6Z+u9uLG2g3/ARBVgsAbFCauFgB
 3g7jo4VIcy1e/Jzv6BK+nv03HqJFNHkcqpd9yD9J5OaSvtIUYpDZI1fsZpyF9PIIyI
 +o2qy3xgytzX6ubvVRhIHR44ljmyp92PqKMmxALps813AOAcV1Rxxh8bnHV6hgH0DR
 5HihUDz84IfAjzomVnIep/O78r5AFTlKjCJ24cqvUOkltQx3vitjs6SKVJTrrEcYKR
 GG61Q0O6JsKsvm49XgaMzIsExXAjxEVj3uv0I9v854Ft3vsN4u/ndb6dVG7OAKi8cb
 MOzRSFyZUku/w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, eric.le.bihan.dev@free.fr,
 fontaine.fabrice@gmail.com, guillaume.chaye@zeetim.com, ju.o@free.fr,
 romain.naour@smile.fr, thomas.petazzoni@bootlin.com
Date: Wed, 23 Dec 2026 15:11:10 +0100
Message-ID: <20261223141110.3536855-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260918225713.4013471-1-thomas@devoogdt.com>
References: <20260204141001.3962397-2-thomas@devoogdt.com>
 <20260918225713.4013471-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPaiLV2828VZc1N1ul/0Shhj25MPZO9xXEe6OJgodVbqDc8tNleEjg0ZweUimV6MF4Up4KQzA2rKIlEwrN0mp6GkuT30bPQLGsG6F82JmXBySIoSOo27
 WWkz0Jshtis2beDqhLy+VOVT9szZtTTl6QvGy+Ke+UeQ6iFpTYuHkE+G4GyY6OO4XHXlwh9Q/VkloljV92uWQohdpr7R/AdRYVLNwnGLksXOI7i/1MXNXPgL
 G2y95u0DCgw8watBzNEaXHnoZ0epOZMghpqQYI5oS6UbII7+ODFkJx2RsL1yIzA4JN1RGnDeenVFpqaqSwsh+iTbPEIHjJXwHNxSTzrxFktziIt2M70GcfvM
 rRsGRO/F3ApIUkbolsJ+AsE3iz5yHmsr10lUtMgtiO11wDHbJwzZSfQ+YZzFm3eG7HQLMiFiJSArs9+kqA6LDKPhnNRbOykp/J0BFP0Hq35jmcm6cgA=
Subject: Re: [Buildroot] [PATCH v8 1/2] package/pkg-cargo: add support for
 prevendored Cargo.lock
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +$(2)_DOWNLOAD_POST_PROCESS_OPTS += -l $$(abspath $(pkgdir)/Cargo.lock)

I tested this with the cargo-c package from 2/2. With the backup site
and the unrelated check-host-bins hook disabled, the vendoring step
reported the supplied Cargo.lock and the resulting archive matched the
expected hash. Setting CARGO_C_CARGO_LOCK_VERSION=2 also changed the
expanded source name to cargo-c-0.10.25-cargo6-lock2.tar.gz.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
