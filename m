Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17659606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qwz4UNUm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Wsm5mKWu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E71E240AE5;
	Wed, 23 Dec 2026 21:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zrafIJ0O_TIV; Wed, 23 Dec 2026 21:50:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0A88240B85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062621;
	b=Jy/ZPoZ8ORDrlaybtfZAWhV2CxE7yxHJodULGOucDz/ykv7FckGjE/u97HqTZX0JrtNo
	 IPc/cRX6SGWwKnnEyaSTOOvLNlaSZqoyHfOFk9dBu/l7lTf8eMguWoIaXaCiwFAtLCXY3
	 Druo0OjgBb9vD1N+X+C55Z9RmgSVevB882lIsG/RPeeCL9kjkgOcRAbzPC6JU/DBATDgq
	 ZTGY+qhGNpqBZXtzQ0iYKGiZSlfTI2JDO74MEwuWSyJgod8lIh4wa5eTXAYL3aTsHcakh
	 sI1C7tGMt9/Nd/is2D6FWcuzZGlnlloRN8dh1+TB0ZGpjVNfpRDYHB0YQWXyejuZhdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062621;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/eUnlcIH+Km2FdsHEKThqs4yow/3SwXoo/ZhHw+aXr4=;
	b=Uo6UQDM2MJL0XQYDIRXJjJuATkqHnf0tSFBDPYcswMCNBhAh3n1TxeL/Bznqnz09Mrah
	 g1QLLlk63HoUoE2c69a+nUGzRhM0yZq3SVyTcR3rCW40vevbq8oioEj6CuC9SL98L3083
	 dMqWEZRBJCwMuzR0fzSCLNSAr9wc2Jj6zk8SD0U8hUFORUnZxZ1XNsAmJLTPEr+xl1t51
	 Ok/7+6RhBXGookIxQ8A53O3lrSI7U4QzWjBPk2a6HuqwXOH7DJyb9WGykPGRZCzwaQU1H
	 yFKpEbH7XHQYP0SXB36Qi1VHqPhzIqvaIfzOJiWY5NPpGkCLO9z/j4aeCCR3WJgQwlQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062621;
	bh=/eUnlcIH+Km2FdsHEKThqs4yow/3SwXoo/ZhHw+aXr4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qwz4UNUmPeYkoPZaovjqKVK3PqH2oOTE1govOImMJSRgQWvcusT1zyIJbpxs6xVEz
	 s7kapMeV0mECtvoxwz0Se/o2DFR8VTUXabEpKToWwlbpYruHv0HBDU01B4xgZ2YmEK
	 KLIhUsf5cfCRqbq99X3/o/oJn6dn+b3QAs4DGv8Un+xaj1Q1mR8nus6Y/IE/oxV7Fb
	 KKMlWsLaTvMreLbXUJ8bmjOdajnT2UrCZL6u172lq6+N6niBA0LiPTuJmX8el/1w05
	 hLxOhgiBepw9AneimW7B61cUKKQl87Si3S2kD1K/PzWIySfOFbYLF08ILTcLe/qbxS
	 saYEyjoFFD/zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A88240B85;
	Wed, 23 Dec 2026 21:50:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DFBB32F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C5FA280F72
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dPHsZyNXvhob for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C63AB80F51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Wsm5mKWu
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C63AB80F51
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:16 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDuxpeWNkTaPgUDvxQkSV; Wed, 23 Dec 2026 22:50:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062615; bh=ITQkXTSEIp2UdV0r6+n6FpKbxHj1CKChpV//T+bYREY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Wsm5mKWuUouC75GevNUnIzazHbFxbEFXsqNutnW7VHO19/wfocJQg2NBdBoHGWw+C
 iF7oRLEBsDHq8RB+8smWm4jVwcAED39lWrR3SoRK+iF/jlO27Qy3F4jvr2xygRXR7W
 E1HQz/VXgo3lbEkcWO9c6CFKTwA6qytnOrQI8bNu2F/60vPe1pZPN7dAXWs2v/CB+9
 Y5+YaXGy/WbRpoV4Yy2UduZ5JnK5qFbuvInfbbkeaNiKaM3DUiw63QdNMuuM72UAi4
 sQ1HDFCt8wiW3ZAG1b2P6tt+asSi3TBEuC/gFAiyrvtPaDl5dp5czhlSInVKKLfRoW
 JW+jxJ0GfQFQw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: friedtj@free.fr
Cc: buildroot@buildroot.org
In-Reply-To: <1051448772.78531592.1739092553405.JavaMail.zimbra@free.fr>
References: <1051448772.78531592.1739092553405.JavaMail.zimbra@free.fr>
Message-ID: <179806261501.1821916.11272459835045064024@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMRApHS9MA3CB5TeaFyTmUahIoEf2LzFg8H8O0wrCcEeB140tIwqwiQrH1dsTIKv8Ruj8XAVeigaINJoI3/eJIZ72zY3cDiKZrfu3DyOe2pY3oVgXQ4V
 ZXtD28r940aflC9RZP8rydCLyCvaAnpug6/P1r0fmV+V8vAr5qCh5jXkP43DJDM6qLCpDOZWfAeHUSCKSg72/WcT+1Y9UCVJf4koVNaF/UaJ1wHGg6zubCZy
 rV6uVBINqkYhZfR5qN4GlK4j0NhmhJrf0v74nyQw+aA=
Subject: Re: [Buildroot] package/python-numpy: fix compilation failure if
 lapack is selected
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

Hi Jean-Michel,

> +PYTHON_NUMPY_CONF_OPTS += -Dlapack=""
>  else
>  PYTHON_NUMPY_CONF_OPTS += -Dlapack=""

I tested NumPy 2.4.0 with BR2_PACKAGE_LAPACK=y using the Bootlin x86-64
glibc toolchain. Both builds passed. On master 9a36dce716 Meson found
LAPACK and readelf -d on _umath_linalg showed a dependency on
liblapack.so.3.

With this change both branches pass an empty lapack option. Buildroot
still builds LAPACK, but NumPy compiles the bundled lapack_lite sources
and liblapack.so.3 disappears from the extension's dependencies.

On 2025.02.x, cffa4cbb83 ("package/python-numpy: fix meson configuration
with LAPACK") already handles the missing pkg-config variables while
keeping LAPACK enabled. NumPy 2.4.0 on master also supplies defaults for
those variables in numpy/meson.build.

I suggest rejecting this workaround. If you still see a failure on a
maintained branch, could you share the defconfig and the first Meson
error?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
