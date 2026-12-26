Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F888606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OtLkZNgX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n/45/29Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E22AC40640;
	Sat, 26 Dec 2026 14:05:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xyiJnNRCV-Iz; Sat, 26 Dec 2026 14:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2E873406CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293901;
	b=rwjOgs432sSMRHy9pZMqPrrwFrrZX46FM+TEexs9o5qmM4G35Mbvl5AvKxe50GhWeQhd
	 P3YEpL7ErApo3a9gzC58ZdAlZPrpSdlvK00yVRFzQCbqrlhh95eP0mOv1EAixz3VYWjiV
	 hVk08Pf8yFPo4Ec8qeuoo1AIYA2o9MAlHE+oinlMVn6KWpaKsmrSoINYO8XpQr9TzZFjS
	 MgUn6rlU/addIdI3djKPgz4NOnObFuetvcpOolMTnfXqpL329nqYhq4XMdaxw4GuilIIH
	 MILm4Za4TIUmL4WKD5XsGmD2HpnH5rvRbdFE7Qzo8GeD5K1Ap/QNR6Cdewz1rRvTfLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fdilGfo1nqnnfxAHd7RhG5rnRa+RECelh/mH5nvWdVg=;
	b=P+y9onzNfZhNKXzC1Ic91RBstEMNcryIjub1sOni//zytyDZbd8a13FuQ5YyxJlgMRAm
	 +JT2FK4YnILNmIVlY81t6LLIun9V8MUB/N7fN7PeICFALVqqyRdr5o06gnThDv5f7PWpv
	 4hiOKGPDMfrN1VPXAHla0RVzpTonRNkEO2wx1jJG6/JknmdPpZj7uyHfSvPGXAtzVxSdF
	 KKJERgV7pAH06eiodI195SR/E2oNsWgYEP1GCIM8bZReqg/kIhVxqCPV1iZyaXYDSz/3U
	 E8pYjASeRNhprP1faJD71Vg2no87TNAoBvWIC8a2wJt/Shvjtra4moeMADmxsbhvjyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="n/45/29Q";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293901;
	bh=fdilGfo1nqnnfxAHd7RhG5rnRa+RECelh/mH5nvWdVg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OtLkZNgXkzmJXwguknGE0eXPZs2fJ4/1Jdirwi5S2VpG2b7DdDdN0cw8EwVykKcOA
	 GhBq8pCnGpOq0IExuGY8mZRW318Jxbbgh+AGZRqTsnRlKeC3z009ZaB355kXg0myvi
	 0GnjltbGqhW0bOKEGed5a18EgtpD/eaY3lio138ZZTjOlQhnkas7/HuK8aoxQwIoqZ
	 vv+ZM9JpQohXBdXCFd+Ok7CNakiCnCSSpI/Md7bWOFbbkpFsRMyxuom7d0xEig9b9/
	 aEOtrZcf32m+jn2aC0EcrOISC8w7yoqqORBwW9MZqMnKOy4H3nV5H/hhxAaDnNbADk
	 ZTtYv+4xnD0IA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E873406CF;
	Sat, 26 Dec 2026 14:05:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 66230D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4BAFA408E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gim8kmpkDsr0 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D5108406C3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=n/45/29Q
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D5108406C3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:55 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSOCx7W0Oct6mhSODxIJCb; Sat, 26 Dec 2026 15:04:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293894; bh=poSFswc9hFLiSk2XS1Rmza/HCh6WjqBVhjtywrDqTR0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=n/45/29QnLQq8asKnHa6diAFzzVnKcb2xglqtTZVyT+hhnEnrzprqprfs7NPqzizv
 KLOglA709ngLS0FqzTjQFEm6reDMM6MMF8rduj/gMwIPNNxSGFL1WrSG7gCReGSmy3
 jtNeS6Wn2+E+G5J8KzXMjwBWYmEgq1xB+A6N6T5U5DNB7eUx1hCOCnw+QzIBlrtKn7
 xMkjrjl7Ph1SjN+oKNamU1cRmBh2w6MJuAUuitvp7pYorcc6rkSeZhURc36iH5cjjo
 hxTJdXVCQ9+3BiXaDmA+38gL90K1nGUCRq0ZTIVGCMDM5f52TsS40IhSfZA4LTzi/K
 jVYgo7z8Kjgfg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, ricardo.martincoski@gmail.com
In-Reply-To: <20261107163414.560896-3-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-3-angelo.compagnucci@gmail.com>
Message-ID: <179829389394.2885404.13493229405494931547@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG2OEzFlhXJS9k2RxtX3u+9n3idUN8Y0hQjnS/UliU1sHXUWSrOIkmrdAAc/L2UC4Lm1ebnLhbH3TKq235T3XIG+8ToQSXOkcQ9+mX62FOVXaJW03UEO
 whEhhPS/nh+j6tpw5/qiNvmzLdB2Il6XeZEws2iPF9L8je5s/Fu+oh2UmghVO08YaMS9H/3e82acSrQJVJ5ujF/EueXG3mL8WXvdZ6oNPn3xHs4oBcAI8K5U
 s8HpC2U2Uk2KuIhYXhy5rAcVdy2RNdaYoAIYrQoDRPXVlLENAIgYueXGaDQOWiUuffmHoLkWfpuJ4xqz9lQ4Y2scNC3rtLI/fBG9EBg8lNM=
Subject: Re: [Buildroot] [PATCH v4 02/15] utils/check-package: support
 inline flags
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

Hi Angelo, hi Ricardo,

> +        found = self.disable.findall(line_before)

Two flags for the same check on one line lose the first flag.
With a Demo check declaring one and two, I tried

    # check-package Demo_one Demo_two

Only two is set. The leading .* consumes the first match. With
Demo Demo_two the request to skip the next line is lost as well.

I split the prefix check from the repeated matches. In __init__

    self.disable = re.compile(r"\b{}({})\b".format(self.__class__.__name__, flags_pattern))

and just before findall()

    if not line_before.lstrip().startswith("# check-package "):
        return False

Both flags are then set and the mixed case works in either order.
All 373 tests still pass. I'd fold this in if multiple flags on
one line are intended.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
