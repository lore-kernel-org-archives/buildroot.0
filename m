Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6328D606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g61KMN/P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ifiJ3kkw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3184260BA6;
	Thu, 24 Dec 2026 07:41:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dHivXRUc6nId; Thu, 24 Dec 2026 07:41:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 437D360B0C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098112;
	b=OJHlxzePEAcUv7NZspZppPvNnzmmYpaSN5Voph2tlvAEzaW0pQxj7eThHy05y+7tWemH
	 hZ+MkSkl9moCsDrXu4sa4RfbzcxLPEmSY7GyUq2abJV4HjJ+6O7ehah6y6GP87u7RDJtq
	 igpLxpGM/UW4bU1Nni5i8KiukvyfkZG+Q0749jLzEb6acfv6is5nXDSOOkD67dFPQVgSM
	 RataMGJ6sVe7EEMBL9h6NcSgncVOGS4kT3T9NlxnUUJW06g9Q6k01uY6dZq1safQ0+NQQ
	 u4xNFn6yjV+EK+ledvPttmQaTjY/bd/D3ZWdbBjmGSZ0R8a1tJ6zF8Jd+76OUD6Ge3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098112;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=s1wSSSWnf0PbUWXLWQxDtjeJ31OCdFZRCSmCFKJW0DM=;
	b=TTRzh4XDHs6/g2gYJfyyQasqHcyw9HQZAgw/sVhLGYJ1vO24eU51biWkghCZ53uShozw
	 Zq06pL8kWzOcFHf6wX/Ehw0imj4Rpo0R+zg7/fuC7EObJN8+rcztmN+Ec25nkd5zr1TA3
	 w+Ml2qD9d0BXSrRHBfuq2W7ynJ+tFmWKxDQq/OQ3DF+L5oev98PCURJRkayMmDfShFpD9
	 P7VIDYzUKDfBg36tThTRlLToz4+owIT2Jx1/mFTFaE5qm02fvf//925ExfTcIZXF9DCgI
	 IKI8ngoF2sU4DtKi3lfDQasT6g7mA0S2CMdMlmNNqVxjMiu6wJegxjU1jJ/T3YxCAog==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098112;
	bh=s1wSSSWnf0PbUWXLWQxDtjeJ31OCdFZRCSmCFKJW0DM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g61KMN/PYXCWf++8NbQGrgVTinWQ6LYpEW4OUquSLmx9pm2g6uw2RJMmzRIXl7PQK
	 P0Ah1XBqP+WiyNMpKFZXvPS7zA9V40zU3bFAspzf9Q/5xiDtx3Roi5yl3pNYzfB+Gk
	 8mmznoxMOFwjUO6I0i980rNPCHK+ZI3OBeApFP9PZBhe8WZfnxRjDJPwxoQJYrbPgc
	 LqcQg/+afhgt/MmveGtdCrQAXlAIY9o6PLiavLyWx1WGHpj6EUkdLyFbuHF+7lu0DY
	 txllbCPd3olIKQhqDdm92LZ7phpl21C27Er39XuYtlnpgFytFpun/2NZTFQ03F1owQ
	 O1dqbx7g+tSrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 437D360B0C;
	Thu, 24 Dec 2026 07:41:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 21DF1D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 07C3840C2E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WW5xn9HlyuDi for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:41:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6433640C0C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ifiJ3kkw
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6433640C0C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSHxFNVt6VShgdSIxmTKC; Thu, 24 Dec 2026 08:41:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098102; bh=wWw/8J5Thls57CgBrFqfaWoQKGtiqka2Bb2dU8b1zIU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ifiJ3kkwhTLP4zvdb8J+6fDCO6+Ond2Q2OxO/+99/DScZt9+nw2vdTM+3cuRTiuNS
 jF39pocEItBIGvO7EsSuqt7M7De6s+lHbbLO/XAAhSQhopfb87HURWc/bhacIV54rh
 dn3YdE8lVkg0FGRM0TF3dAhdHHs3zjZiA19wsWJkEX2dLHk4VHfCNHpH53B33EERVC
 XpwjRsT+y5b1bq331d9LUTiMuSoVlri0YABJ3AX+tB2PqffSKm2jC6RwR75zcnxet4
 /8fAWQthZz4MbRwAvJSyoSQo1Pb9Wyn3hQFL+YhC+6HTs2XP72dlbZmyzKsg483FjV
 q6hO7hVtIFBVw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Colin Foster <colin.foster@in-advantage.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230526175506.1071354-3-colin.foster@in-advantage.com>
References: <20230526175506.1071354-1-colin.foster@in-advantage.com>
 <20230526175506.1071354-3-colin.foster@in-advantage.com>
Message-ID: <179809810217.598798.12622789365404866189@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:41:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKsG/i3/i2iu5oC1AHpNdER1tebBwJMV+A2XhsVwAjg5BtxzsfMEKcp8WDDDKKDOtaB0bQ1Q/XVDP5EDLVA4qT1TO0+FXSSs/+36UJSZWQEJjTqPWyZz
 6or+1Ph5uouyGOu6Gz9p4s+C624sx3CVVJ4GB2dV2ufwhsoWnTCfx17GEtzXtGxtwbQFpboYqtJRuo4DhpuGCJGgpfqXh1beMFSFaCqjImkGs7XoD59A0CBd
 EFc8OAoJk7+A5V92JmhrH07Tg2OU8raKzaLt1hCJgholJXVkONe9SBrXrqbRZKR8
Subject: Re: [Buildroot] [v2 2/2] bootpc: add dhcp-like configuration ability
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

Hi Colin,

> +route add default dev $INTERFACE

I ran the wrapper with stubbed commands and a failing BOOTP client on
eth1. The script tried to add a default route, ran route del default
without specifying a device, then brought eth1 down. If the add failed
because another default route already existed, this can remove that
route. Please track which changes succeeded, undo only those changes and
preserve the original interface state.

> +TMPFILE=`mktemp /tmp/bootpc.XXXXXX`

Please check the mktemp result, quote the file path and use a cleanup
trap. Please also fix the ShellCheck diagnostics instead of adding a
blanket exception.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
