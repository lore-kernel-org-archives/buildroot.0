Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CA4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VHogInQH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l+CZ3IlI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57A6F60833;
	Thu, 24 Dec 2026 14:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rULffFXw1vnu; Thu, 24 Dec 2026 14:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7BFC86083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121101;
	b=qYqMOKSHBaIkPUqPEizfXaQQKhKEsQhY/IgPuz/tmcpuEmZ2laQpcTMHiBn/iyBoV3F5
	 xcA31fy6MeBcV0GICzkSB1osLFZWM2iF9nixnq/bnz4qZHvdT5+LewYKwfDsnLEJ9wiOt
	 P7v0+bJDiFjCX0HUIeN88+5C9gEQglZhFp3I34CnLXM+TbmXjADU7xg6c5uHoTVwiGrdr
	 r1gFLoCQmshI5NdsadF07tfoAe3qmlL/+cihppHkiWBUAJxH1Bdssz/idwzxIobnITKWD
	 +scL4EIOsgeOwIFKXjlNKp4+t+tA9Zh1vvOxXnxdO/zse+JrNjV6YpEW9dEtw+C2ziw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121101;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+ssJ/F+ogVlegP5nKE+dtKszzlXMyS6B8zGidX/l2Yg=;
	b=iCElt5C1Av7Qgb88KiYsrH0gM11UTzgBqTCahriEIKKRKjQwswoqitbqTUOQnrEzfwMA
	 HdQFpOAbSjr4cW43gv95AaI7GOuDSaC/f2sR128/mq1DCSQyXxYCIo+SrcaEAZzKk4PC1
	 Ip2b5eDYRoVibTnE7uPPXxI+Y7SguY8PdU/3dg61I7ttdfsL8v+vRBYCdPGHXzqdG+Yvw
	 z0S8bZ2Xm3B0/E/xD7kq7XNYyDyBK7pUTd/HYyweaIfuqZk1GthYIaS/vxVZG+84X0rh4
	 qL7it7IBRIOaSchL7XF29OkjlilBtG0LhM/Y93UpRjlz1J5IhojdQ7IBov8NXVtZJtg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l+CZ3IlI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121101;
	bh=+ssJ/F+ogVlegP5nKE+dtKszzlXMyS6B8zGidX/l2Yg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VHogInQH8osVp/xu6F+NDTDB6pjoZy8tRqh/nlLbvc8+IZU25ltmsv7CIReha4Xde
	 ceLXxLm2U0oLggdNpf0OvWZydDD9qiLzaOulBRGJ/65czwoaW1jbJ82vKe6G8Reilz
	 nJp9gaolv/xaDmWYhIL66IZnNY+1CM0sfPRg9nQRubeO/hgj1IbM5qgImy1I94VR8y
	 1jYYKiyWHTEVNxSAo6ji6LTBX6kbQB0+kDv/MkfuwU0qDg8gQHRat10kphbydGZJzi
	 zg2/Roscc52g9rx3XVqEIuGx+t89wjFsZe620LA7PKw7e2/pD7pM2tdCIPasdzca0r
	 JmcMb+reb9bRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7BFC86083B;
	Thu, 24 Dec 2026 14:05:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5AA003A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4C2EB60833
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z5s69t24_55Y for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 718AE606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=l+CZ3IlI
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 718AE606E5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:57 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjR9xOpJQiOfWgjRBxA8sR; Thu, 24 Dec 2026 15:04:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121097; bh=Kc0rvtZo0wuYtjzY1XxLsCVkEfz7XpKVpupS4F75tMU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=l+CZ3IlIUnmhuc1Se4Ph49j+696q4PLoMmOgLZOoo5PP6Cz0LXfKdjRj8ooNsGEjR
 2yDx72w1vdHobf6wnGf/tB93bOFrwLXj28UBociB4pzV0XpgiosoLsNRk/LJVd9aIr
 WKKVoLL5FO4bKHR8m2JKMKbbL+cw1vGdP8SpaLoplmrX1R1yxzlbNIYj9uvy6jwQVq
 DcMu8BEp7OlXAsyDyEIa+IflgATB9vwNoFmJxuEf16BCsZ3XL2oCAa+YaPttExyK8u
 D4pUxLOKlLEh/7qpbx8cvUOrM59Xw+XrO5V6b8MiTrzUvaJ7YRAN13SPIUihuzaMrg
 t8+G36++ZrAwQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261024195406.2164767-2-james.hilliard1@gmail.com>
References: <20261024195406.2164767-1-james.hilliard1@gmail.com>
 <20261024195406.2164767-2-james.hilliard1@gmail.com>
Message-ID: <179812109707.3799525.270136717978061382@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHk61Fhpjt5N0kZ2EMn9KhJIeGRzIkG8QYMlTyiBn3V7hkR8SxifMDDU/iaFl9SWvJONSMxcs1V84XuYEtTVshemZcAr7WZAEHBG1M6vQLcu2CI1nUtH
 hAjCtd7lA6yRePUsQkbjgtvBm9BZDxbl6Fek66knZlPfsl4hyeHQgnFU/loxOmtO2LURkkgWunK4coaxSayB00/cT2G7zzCv8RH1FirtBIDHx3T0ll12Ft5g
 rkG0tFy5Ibw9jNWlDBfhRHzFG0ex/qLHfbABZsy7u4Y=
Subject: Re: [Buildroot] [PATCH 2/2] package/python-bidict: use uv setup type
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

Hi James,

> +PYTHON_BIDICT_SETUP_TYPE = uv

I checked the expanded dependencies after dropping the explicit
assignment. host-python-uv-build still appears exactly once, and the
backend matches bidict 0.24.1's pyproject.toml. I built python-bidict
and checked an inverse lookup by importing the installed pure Python
package from the target directory under Buildroot's host Python.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
