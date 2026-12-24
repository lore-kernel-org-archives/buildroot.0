Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0474F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GQRihlHO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=K2wbkQxY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3EA660BC2;
	Thu, 24 Dec 2026 07:42:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4mRrrrgxEM_B; Thu, 24 Dec 2026 07:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0444860BA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098174;
	b=pE+CSHNYRdoTzbM2ESKd+T71ubsHazYs24BGmuLR6WEVaiVTlC641RATAmwxwQH3XoN5
	 vJvsfRN/lZl4mpZlfkN1H4sFkNapC0tVfZW3HWprOZRzd0WowoDs/Wk8YzR3lc+9PG0Lm
	 1jNndxXYbaL9BIn2DzJDkEyuNZ+ulWV2JnCVtea/TyjWauS/jzOm0SpMe9Y2QIZXIY2cu
	 hGTkTtJAvafEXiAb7+u3SppoPvksyeSK4itAzxOG73Nji0NwHbBCTd2/VD/LPHvWtw5CS
	 0BTPBvIuvJnR5mpOF/roTIhLrsScZe1ZOQm+DXPLMVXUp9XNzWK4NFwrO6qgQeKLLPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=l3FjMVcMUMjdUDEakqBxvVxUCbYxexz3DWwGWujF0hw=;
	b=R0OrMYV/PMZ5roCFbHvE+DHYqFyCVh9+bCFQByYW7Mts2h/r4yfAooLcaIdPxdv9w58o
	 hOp2T9GvOAoGwpw+EYNzsHHM1dU12XYiyCz010JnqvzUtspNLxcw7ggPfD8GeFuOXIzpr
	 MeMkbBQpKNedVZgbOWtkoyp4vDjl6z2DWcgU1nrbl0TN95XGMgw6EonjnX2BjT2FT6/Cx
	 afX7lsHohvZtX1kmWgbH+pQcfvENsHCWZprZSEmYTGbVYPk2/wDmUCJw1lRKQZLJikm0Q
	 0m96TTfk7HOsp5AAMVhqi9BghhNwvFOZovVET4Fcpdtxm99QzOvVKRgS/bE78dKbmOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=K2wbkQxY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098174;
	bh=l3FjMVcMUMjdUDEakqBxvVxUCbYxexz3DWwGWujF0hw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GQRihlHOK+iOWgfFRIf2eGytOSdEfZ0tRmc8Vo6osX/GoYKUCliZcaoAJd1KuDIAQ
	 eUJvj7l59R4YwmYghN0G1l1GAQt9BIexyJJ7DLYcpARHYsCZ+aC2QK7GEVy+KN3/oK
	 11YhGF81sm7xz21Sb25IkqzGZEB9v3jGJT4vwjd1d8Tx+M6TYakEMi6TxINVUckQMj
	 sA8yiK5bNuUSGBmxlQcueM9fU2ZkHdLL4SGdy6amV+UP2rgzDaWac+PwJa7zMjkcaa
	 LGvim9pCOgBGpGfFb50z7q1r2+qglC2FVQyrDDGi/RPJSJ0QeZHo7pZI4Cwas+0ugm
	 y0EeUpbDnAI4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0444860BA8;
	Thu, 24 Dec 2026 07:42:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E580D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 101C660BBC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mhq4gsn8Nl-0 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C8E7760B0C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=K2wbkQxY
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C8E7760B0C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdTJxJ2R3iOfWgdTLx6jjK; Thu, 24 Dec 2026 08:42:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098167; bh=uq/LDPo0KnHPkEg39EV/NVNtocscU90/vb2VOC5TVfY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=K2wbkQxYU4l/xYpgUdOW5IGTY9SjL1wC1vouv3m3z5tfKeVfEJdKw0cfx35/tZR32
 GywyDlO0ycDAEIKs4k85YUewmNhm6ciWWgnyhC4YLpGHCDRp9pyuWCGWBlWHGgmOAW
 377of0RNDHd/zJ6VdP/jhBYzSBY7xRCOISgotl2qCRigYDIFsE8iuI+Kg6qdMTY1Px
 LcYZsKfsnnJpohV6j5dFjwOe11gYGPmXou2H3PDZUqtepcx/cXoNAiUcU4gVUuP0lF
 LfpiE801qIK5V7bereMEYKbS/++8qoz2DP2pRfyW4/bpTOVMovBr7Yp3Qxvgh336lY
 brKthTUlXyIAQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
In-Reply-To: <ZsbXKHaE9TKpZjJz@waldemar-brodkorb.de>
References: <ZsbXKHaE9TKpZjJz@waldemar-brodkorb.de>
Message-ID: <179809816741.598798.12175452362480405575@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEh+z2LL4PNjKot/N/9ywV1veCbIBQ6CZtsMvlj33uWyENDOwyvSkQDIycMoz1/sClSeZFCtdhvieSxk4c7n6oRQyFw+MU1HDYMrMLFeehEUmwKD/ilz
 kUVUraDKFfJwp7qoQeQH0XhCJ/5LBaEK89jabyzq55tM8IZopYxEtHyDHDsI/bvmNFgbNzPEKL7Et1ucIFIhAHCAwEoCLc6XtKbKGsX2y4dBLqEDcX4Zs0hU
 nwiJ7mu3nJivIoRKlRqoWWeiywot50RG2AJnLPsQQng=
Subject: Re: [Buildroot] [PATCH v2] package/libsepol: fix reallocarray
 detection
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

Hi Waldemar,

> ++ifeq (yes,$(shell printf '${H}define _GNU_SOURCE\n${H}include <stdlib.h>\nint main(void){void*p=reallocarray(NULL, 1, sizeof(char));return 0;}' | $(CC) -x c - >/dev/null 2>&1 && echo yes))

I checked the linked autobuilder configuration and reproduced the
failure on master with libsepol 3.10 and Bootlin Xtensa LX60 uClibc
2026.08-1 (GCC 15.3.0, binutils 2.45.1). Linking the probe to /dev/null
failed with 'file truncated'. The build then failed in private.h because
reallocarray was already declared.

The patch against 3.6 no longer applies. Removing -o /dev/null from the
current probe left an a.out in src on x86-64, even during make -n.
Instead I tried a unique output from mktemp with an EXIT trap to remove
it, preserving the current compiler and linker flags. The Xtensa build
then defined HAVE_REALLOCARRAY, installed libsepol and left no temporary
file. Could you send a rebased version with cleanup and share the
current reproducer upstream?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
