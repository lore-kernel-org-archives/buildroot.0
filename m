Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC73606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FZQhzYAV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ixhzf/B9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C36140C5E;
	Thu, 24 Dec 2026 07:41:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4l6dPvDwrZW9; Thu, 24 Dec 2026 07:41:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 279E640C3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098110;
	b=sDtgDh1nFp3nThNpWyw8S5OblmKz08F9W5wgD0OOnGHgxtDVEQv6aMIRTQFxsdcPgEu0
	 gSOh/Q/N2udqCrkyUoEAs5inVwidjJ0zQ1ac/IqnNTYuZhICKEwLEv2dEUWnuwO8bM06q
	 NcVPmgzbQtRzy1xkJbeDeBaQ/4x+cWOW21VvNpgu6WBpaAYh7bWe4WSX15FHvCIkhTGce
	 GLqj7x5jofVQMRtDSpFs+JSTLGfIbif9nclgy0FSAqCMvVSuJvwgDoM3EFoJRibYU8bhw
	 uXUoWlqKI4nNm5FcjRJpXww3/Yq23tXvXtjEBAAOA32NhwhKoUODK9LWaGYPGZ69xIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aWp7WVlkxsTE2hsD0uvxDsY2tIRuSM9h++Iyhhd3nDw=;
	b=IRvpJhmo8bYbmbgK11osC4DjQ4CMQn97ckug/wLtysFE8AAEkK5nNpTFcoXn7NF7bM4R
	 KPSIBL//FlgTxZadLF5vNLGEXknjvEbdqYWQQ9+VF7SYS2odqNNU2Wd/vP4i4LmvdLi/a
	 4prR1jMcqZSJ1W4kq3vGq0VoUhFtAZrWXyW4IL+5w71SQWJzoPMSBBVvqxj+2FKJapKUR
	 mB/+7z0ct+mxP/kbE/Q4r21STXek7XuWJdhiCrm5QrbnGVRu1mebJJvJcdAxpn9pv3cU4
	 mVxQIpQ4p/kNBu19CkJWwOuo4OCPgTYILz3QOlv23HA61KeDoLZJ/vkIwg37M8ICypw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098110;
	bh=aWp7WVlkxsTE2hsD0uvxDsY2tIRuSM9h++Iyhhd3nDw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FZQhzYAVCwA5GzNSiJks7TkLFoCVe0A867AE5j+o0qlpGIdVRFfoSRJLmf9PM4Xfw
	 jRLABC5ZaQK+De7557PFnL3vuqdSEd2hvAo6gROXMex6O5iOB2d9JIMzXaHVT6dTPn
	 i5qmpOLJEqRoOFcEJxAc645rX3aI6exJMH8NIlKt6DXdvXNowFdanvOH9V9PR5F2ud
	 q5lAKxzhVf2mP08B9iBWD35wBInHExGPatdqaeO33yZBZh+5jgOPXtlEyo2o5EBzHW
	 ph0oOvInqekKW96V5LoYayjgNLzwKj1yZc02NU8VFOxWllTGQHWCG65kBI5kelKY1k
	 fPtMQmJmM8t/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 279E640C3C;
	Thu, 24 Dec 2026 07:41:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EB39D35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F4148809C2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AddSmzvKX8KJ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:41:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6436480972
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ixhzf/B9
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6436480972
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSHxFNVt6VShgdSHxmTJv; Thu, 24 Dec 2026 08:41:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098101; bh=Kh1ysmi0PPcSvk2J7IPRNF6vfaXo6uoH5w7ONthk9iU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ixhzf/B9SA5+jVEs4dXaFN6aNPBiTJy5MOPGA+cxgXmXybMrJp3VY90uxxwwISdbX
 kRs1GIlXaGGmfteHytLJ6ZPHyzKqBv+AWjT8qVTCxXl4nTCvYuwBZLsElabktj68Ip
 7bu52MC+i+WXsiZ4D1eZRJtunED7B5EhRHXuq7RJXN0XvNMziNTT/Q1Oid3t/a/MLW
 adDmTJe1K4XWKTFCEZY3gta7f+30yPWWnPEWePoBTKuS0jDfU0HOydENpv7hCk5jmC
 a2ZLKdu4X8oGgw0NjMPFDyzcBJ5aVS2UoQ/3H/D9UCqyuGfwMpUqcE6uyNO+6qY2YI
 WJ7Br6sXmfrSw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ricardo Martincoski <ricardo.martincoski@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230101233653.487175-29-ricardo.martincoski@gmail.com>
References: <20230101233653.487175-1-ricardo.martincoski@gmail.com>
 <20230101233653.487175-29-ricardo.martincoski@gmail.com>
Message-ID: <179809810145.598798.931470338987760081@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:41:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIAXGsCZFdTR8mBlgqx7nLFHDHPtiYr2nOgD/vunoB+9tfqtWFCYI2GAbOIAiyrgq43yvanS+KhkaT7YxkKxoW8ngINXwwg+eNj+GHCcyJzrytIZe34m
 JFEd/37gF+quvlfa8CCNGo1urnO3bV0rZF2bjEnWdfNkB2Dkd1YP2yTWcJ/cw3nBBp7TEzMlNDwoJpv/FPkYclsTsaXxL2443K6tmCwpNvOnR7LFbwpZihw5
 6eYpATlmvmfLrtzbDDJ2XOteLXOhJpn3QA9pd3npbGphJazZXasfG7dwusqCPsOs
Subject: Re: [Buildroot] [PATCH 28/29] utils/check-package: warn about
 disabled install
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

Hi Ricardo,

> +        self.INSTALL_STAGING = re.compile(r"\s*{}_INSTALL_STAGING\s*=\s*YES".format(self.package))

I tried a generic package containing BRPROBE_INSTALL_STAGING := YES
followed by a BRPROBE_INSTALL_STAGING_CMDS definition. DisabledInstall
reported that the commands would never run. The assignment is valid, but
this expression only accepts =. Could you handle := as well and cover
this for staging, images and target in the tests?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
