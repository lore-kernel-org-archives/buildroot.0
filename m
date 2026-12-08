Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECD1606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 08:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a2dLY89Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=MdmuO127
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93EAB80E1F;
	Tue,  8 Dec 2026 08:03:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h_CkcHpYyyxf; Tue,  8 Dec 2026 08:03:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DFCFF80DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796717023;
	b=TVKc0+zBSupVZA4K5B1U4qUpojnR+UAlLVUzrJD0lKtL/4soI6Ub7f84Zp5sEHzrIERp
	 eqQjoONfn83aDay4fq+ySQl8roIyC1ufr9LSXwDXVU1CXrxVWQLhC73lHOZ0aqT9mAK8p
	 O3zpbf92gsoexsLgqIl+nsM9ScfEfuVokpaSHMtnW/Pf1rpBRZTEifT95RLjcZuH1sPBv
	 zCGsfsIpS3ApE3kvFHAZD7whmdCqLeT7IRsKZdTVCzlG4cS3X+2Hxyx890/dp0CtR+lwa
	 9JCxj8kT5P7T7MXUPeNHCqI+amxJsf2650y0YsLXCXvrzN9edqrvzAwyn+gKrKpRRrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796717023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=569Zm/1B6CiJKJbtVbNuNFufT5rKYH2q5L05X41kyrE=;
	b=O5wGnQORGu1DNntTeIGn1fvfrBDbdvQeNFbPRzPaqDhE3yT9UdKtE/wUnAddjtCg+SAw
	 tJnePIMzf5K65sRiXSzGkxrh3Rul0wRLf1gED7nxUiGWh+9wsirmMt/jwY73jGqaSUA9J
	 +6ShZfAbkRCAdRWIPm4MdKerGOZ8wyXEc8N0nFAxJahizSn4wVI2T0P0K5Mo42UUY/EJn
	 5GUfLZOMtKxQ3xCkr64/IilrH7XgEo3jLJh4W77J+WDTdygjZmJvXkns/8WKIPFiNP6QH
	 dVFuMSWFi3OsGGMqhOj309A+g3c5VHv+0fLQTt5MMaxKYzkvKVpZcGsKaPBHecY4LVg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796717023;
	bh=569Zm/1B6CiJKJbtVbNuNFufT5rKYH2q5L05X41kyrE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=a2dLY89QfcVIdNI7j/BkGfmRTzNjh5TntLHRbfJj58E+xkzsLLqG3MxuwBNnkAAGY
	 4wSH/OmTvyBg9h9USFLDWqr9lgC4L2G3ESygq1OUf7jd5p0JRrcit6TfXGIJzg2rPm
	 +JCE4kJ5kJJqlVdbkjVOgGaG1s55OTKK29tN6dxDhdRnTF9qbDerEfB1lrLeTttlF8
	 DqrVTMD+p2cbkZ/KZPRK2rU2jdNf7XSYjB7y4DCZcABiQTEqMjeRlgru74ya2InFiE
	 1ES3jb1J4GrSvVAc9DEMvlfts/y9mkXzpuDtO8Bzj+x5//T2dS5O8I9tQGvMMzbMmS
	 mvb51g68C4HzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DFCFF80DE7;
	Tue,  8 Dec 2026 08:03:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5343495F
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 08:03:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 39B4B406F5
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 08:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id phoyLR9iJvTq for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 08:03:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84BC8406BD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=MdmuO127
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 84BC8406BD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 08:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796717016;
 bh=2iRU5ZpYnkXCkFe8m6yVT/yL8ttKT9QwdlMOlpXNxNk=;
 h=From:To:Subject:Date:From;
 b=MdmuO127X/Tflf39g5ZiML0Rz6RtjxMp9IgqmeATYwxFRkjdzCvAsKupoSqyitqbC
 9roXJ927zT3cemzZdncFFjLG6jlzA7SrtwVVqPqkKXxGvJAXOHuxDOCGmOlvDkyoDv
 mOCMsKfxxd+WaekdzmgReuFruw/M+ZFs6PXKtYBLMHUy0zq9nw2pPIUu64ec0O0m2s
 Hzz2VtOXBa/rtWIvXOJotkEnKV/eioNbKnPDPjbXM6WdbeMLwAL0B1GoV44Dr5Er7L
 SSuxBa2fAzXblfHsUUUlqwQZf3cCVD+ybp8ooKF1bbZjXmaND9y0pQLV0dlHyOVLpR
 Df3Mk3rg7VGnA==
X-KAS-Sym: v3:f51bdf72230551df:K3Mj/kvVs3GX1+8wHpGuuMPO2cs91UwNleu7rnEHV+zkQ
 jKkPgL1FpbSiig0XitYX4phzxvwVYUE9i9hfEtTSCSQ8UzqJWMVaUazLlLC2MogP6PCGdOXDM/h
 JiBi1H4G4beeEYWmHHPqc2ADLsp0cJ/+XUWHVu5STvVmS1iW+ZGjl2qcsbI/1P+JSUS8fPslhpm
 5XN0yAzw53krfME2EdFe7PUIVzQpe4B6dYDgvv+7s9hssGXi/vabtiSj+E2nZ/7r67glA7yI9f3
 0qeN1JtQ/NJwi/6EZQGnUUjz1E3i0zWL24HDjVqKH5dZHVkHVXMMs6jnneWshdNmB0qNUqhw==:
 va/D4WqgA4BqPJNGQ+NQpCZjXYliokUeuM6nIeipos2BAXu96nkfFkC9zABXaic1oiG5BQAtIcT
 MMcPeMhWBrMZpXyzmW9cZ6yY5D/8Z5mBcWPbbTQvUYuggxOOJy9zCMcgxLJ/KI4EC+PJJT9Waol
 IloFx/52qF9B/A99Uo/cBUbW/bm3O9DOJMEFeHmDs0ufvtmPXUeM88ePpMUNUF06In0UuLD7Xs3
 nHYlN75JrPi746Qv/K2WIv03aw9L2fsPIJb0P5ESW489xjOom2h2+s/oUfT6utkW3UsROAQFtsD
 tfIZnHGLEadMa27CkVJ9gnOvQ61gceBUYb6ksqWPUEG50YjW5uW5CXSQHnexxLDe/feD7xo94Jz
 s1aN67Lt07EAUfGk0ZFFW3JAfjuchunHa5ldmfRnYc+mwnoDiKL96jKRLfm0qYZpjRToqfAlOWi
 QylHHAxNR2Y2KzGomf4bRtLaxzfXPGQLiRwCFjj7krJnT3Pg5YMjWkWPVrUMqegbgTzeIAH771r
 9niqPUeGxA9K27QwbAsABdvD4MDQ0P7v2U724eLrX1RE5E4f3451yZ0sSrptH++t3evtxrNvVp9
 oLbVIA==
Received: from fli4l.lan.fli4l (p54a1b160.dip0.t-ipconnect.de [84.161.177.96])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 30CE8A4C5C64
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:03:36 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:35378)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xaqAh-000000005Lm-40ZQ
 for buildroot@buildroot.org; Tue, 08 Dec 2026 09:03:35 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 09:03:34 +0100
Message-ID: <20261208080335.3655755-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/2] package/intel-mediadriver: bump version to
 26.4.4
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/intel/media-driver/releases/tag/intel-media-26.4.4

Removed patch which is not needed anymore due to upstream commit
https://github.com/intel/media-driver/commit/56a34b35e26e99a4cc18f8c72a84218c9d96dca4

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 ...ate-cmake_minimum_required-to-3.5-co.patch | 149 ------------------
 .../intel-mediadriver/intel-mediadriver.hash  |   2 +-
 .../intel-mediadriver/intel-mediadriver.mk    |   2 +-
 3 files changed, 2 insertions(+), 151 deletions(-)
 delete mode 100644 package/intel-mediadriver/0001-Media-Common-Update-cmake_minimum_required-to-3.5-co.patch

diff --git a/package/intel-mediadriver/0001-Media-Common-Update-cmake_minimum_required-to-3.5-co.patch b/package/intel-mediadriver/0001-Media-Common-Update-cmake_minimum_required-to-3.5-co.patch
deleted file mode 100644
index a4ec03d307..0000000000
--- a/package/intel-mediadriver/0001-Media-Common-Update-cmake_minimum_required-to-3.5-co.patch
+++ /dev/null
@@ -1,149 +0,0 @@
-From c8a2c037e25498e366467860b461b8681cea5356 Mon Sep 17 00:00:00 2001
-From: Rudi Heitbaum <rudi@heitbaum.com>
-Date: Fri, 28 Mar 2025 05:06:53 +0000
-Subject: [PATCH] [Media Common] Update cmake_minimum_required to 3.5
- consisently across CMakeLists
-
-Some of the CMakeLists.txt are already requiring CMake 3.5.
-Update remaining files to 3.5.
-This supports the compilation with cmake-4.0.0
-
-Signed-off-by: Rudi Heitbaum <rudi@heitbaum.com>
-Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
-Upstream: https://github.com/intel/media-driver/pull/1919
-[Bernd: rebased for version 26.3.5]
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- Tools/MediaDriverTools/GenDmyHex/CMakeLists.txt          | 2 +-
- Tools/MediaDriverTools/GenKrnBin/CMakeLists.txt          | 2 +-
- Tools/MediaDriverTools/KernelBinToSource/CMakeLists.txt  | 2 +-
- Tools/MediaDriverTools/KrnToHex/CMakeLists.txt           | 2 +-
- Tools/MediaDriverTools/KrnToHex_IGA/CMakeLists.txt       | 2 +-
- cmrtlib/CMakeLists.txt                                   | 2 +-
- media_driver/linux/ult/CMakeLists.txt                    | 2 +-
- media_driver/linux/ult/libdrm_mock/CMakeLists.txt        | 2 +-
- media_driver/linux/ult/ult_app/CMakeLists.txt            | 2 +-
- media_driver/linux/ult/ult_app/googletest/CMakeLists.txt | 2 +-
- os_release_info.cmake                                    | 2 +-
- 12 files changed, 12 insertions(+), 12 deletions(-)
-
-diff --git a/Tools/MediaDriverTools/GenDmyHex/CMakeLists.txt b/Tools/MediaDriverTools/GenDmyHex/CMakeLists.txt
-index 2c72d282d..025b93542 100644
---- a/Tools/MediaDriverTools/GenDmyHex/CMakeLists.txt
-+++ b/Tools/MediaDriverTools/GenDmyHex/CMakeLists.txt
-@@ -18,7 +18,7 @@
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR 
- # OTHER DEALINGS IN THE SOFTWARE.
- 
--cmake_minimum_required (VERSION 2.8)
-+cmake_minimum_required(VERSION 3.5)
- project(IntelGenDmyHexTool) 
- add_compile_options(-std=c++11)
- 
-diff --git a/Tools/MediaDriverTools/GenKrnBin/CMakeLists.txt b/Tools/MediaDriverTools/GenKrnBin/CMakeLists.txt
-index cc586ba76..519ca954d 100644
---- a/Tools/MediaDriverTools/GenKrnBin/CMakeLists.txt
-+++ b/Tools/MediaDriverTools/GenKrnBin/CMakeLists.txt
-@@ -18,7 +18,7 @@
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR 
- # OTHER DEALINGS IN THE SOFTWARE.
- 
--cmake_minimum_required(VERSION 2.6)
-+cmake_minimum_required(VERSION 3.5)
- 
- project(GenKrnBin)
- 
-diff --git a/Tools/MediaDriverTools/KernelBinToSource/CMakeLists.txt b/Tools/MediaDriverTools/KernelBinToSource/CMakeLists.txt
-index 713d08600..91eacf15d 100644
---- a/Tools/MediaDriverTools/KernelBinToSource/CMakeLists.txt
-+++ b/Tools/MediaDriverTools/KernelBinToSource/CMakeLists.txt
-@@ -18,7 +18,7 @@
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR 
- # OTHER DEALINGS IN THE SOFTWARE.
- 
--cmake_minimum_required (VERSION 2.8)
-+cmake_minimum_required(VERSION 3.5)
- project(IntelKernelBinToSourceTool) 
- add_compile_options(-std=c++11)
- 
-diff --git a/Tools/MediaDriverTools/KrnToHex/CMakeLists.txt b/Tools/MediaDriverTools/KrnToHex/CMakeLists.txt
-index a3cb7341c..e2bfde5e8 100644
---- a/Tools/MediaDriverTools/KrnToHex/CMakeLists.txt
-+++ b/Tools/MediaDriverTools/KrnToHex/CMakeLists.txt
-@@ -18,7 +18,7 @@
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR 
- # OTHER DEALINGS IN THE SOFTWARE.
- 
--cmake_minimum_required (VERSION 2.8)
-+cmake_minimum_required(VERSION 3.5)
- project(KrnToHexTool) 
- add_compile_options(-std=c++11)
- 
-diff --git a/Tools/MediaDriverTools/KrnToHex_IGA/CMakeLists.txt b/Tools/MediaDriverTools/KrnToHex_IGA/CMakeLists.txt
-index af622be19..40e4eba17 100644
---- a/Tools/MediaDriverTools/KrnToHex_IGA/CMakeLists.txt
-+++ b/Tools/MediaDriverTools/KrnToHex_IGA/CMakeLists.txt
-@@ -18,7 +18,7 @@
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- # OTHER DEALINGS IN THE SOFTWARE.
- 
--cmake_minimum_required(VERSION 2.6)
-+cmake_minimum_required(VERSION 3.5)
- 
- project(KrnToHex_IGA)
- 
-diff --git a/media_driver/linux/ult/CMakeLists.txt b/media_driver/linux/ult/CMakeLists.txt
-index 9fb5b39ee..f06b49011 100644
---- a/media_driver/linux/ult/CMakeLists.txt
-+++ b/media_driver/linux/ult/CMakeLists.txt
-@@ -17,7 +17,7 @@
- # OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- # OTHER DEALINGS IN THE SOFTWARE.
--cmake_minimum_required(VERSION 3.1)
-+cmake_minimum_required(VERSION 3.5)
- 
- if ("${BUILD_TYPE}" STREQUAL "debug")
-     set(CMAKE_BUILD_TYPE "Debug")
-diff --git a/media_driver/linux/ult/libdrm_mock/CMakeLists.txt b/media_driver/linux/ult/libdrm_mock/CMakeLists.txt
-index 438715a91..e5d2c88ed 100644
---- a/media_driver/linux/ult/libdrm_mock/CMakeLists.txt
-+++ b/media_driver/linux/ult/libdrm_mock/CMakeLists.txt
-@@ -17,7 +17,7 @@
- # OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- # OTHER DEALINGS IN THE SOFTWARE.
--cmake_minimum_required(VERSION 2.8)
-+cmake_minimum_required(VERSION 3.5)
- 
- project(libdrm_mock)
- 
-diff --git a/media_driver/linux/ult/ult_app/CMakeLists.txt b/media_driver/linux/ult/ult_app/CMakeLists.txt
-index 1b24fed7f..64217b9fe 100644
---- a/media_driver/linux/ult/ult_app/CMakeLists.txt
-+++ b/media_driver/linux/ult/ult_app/CMakeLists.txt
-@@ -17,7 +17,7 @@
- # OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- # OTHER DEALINGS IN THE SOFTWARE.
--cmake_minimum_required(VERSION 3.1)
-+cmake_minimum_required(VERSION 3.5)
- 
- project(devult)
- 
-diff --git a/media_driver/linux/ult/ult_app/googletest/CMakeLists.txt b/media_driver/linux/ult/ult_app/googletest/CMakeLists.txt
-index 6b1f74335..bba044a97 100644
---- a/media_driver/linux/ult/ult_app/googletest/CMakeLists.txt
-+++ b/media_driver/linux/ult/ult_app/googletest/CMakeLists.txt
-@@ -17,7 +17,7 @@
- # OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- # ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- # OTHER DEALINGS IN THE SOFTWARE.
--cmake_minimum_required(VERSION 2.8)
-+cmake_minimum_required(VERSION 3.5)
- 
- project(devult)
- 
--- 
-2.34.1
-
diff --git a/package/intel-mediadriver/intel-mediadriver.hash b/package/intel-mediadriver/intel-mediadriver.hash
index 8db088c2f3..2a97043cf4 100644
--- a/package/intel-mediadriver/intel-mediadriver.hash
+++ b/package/intel-mediadriver/intel-mediadriver.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  eb19d3aef73c57a72ca4272daef16b6398a548db28aa7e175f83686ecd10df6d  intel-media-26.4.3.tar.gz
+sha256  f72b39f325046c811d257fa9cdf239f0f91bfdce357586bd6aa7759b685067d3  intel-media-26.4.4.tar.gz
 sha256  74979d5aaee78b8da82e3aafd415a216b6131dfff6d95d6930927c8a4e3bded3  LICENSE.md
diff --git a/package/intel-mediadriver/intel-mediadriver.mk b/package/intel-mediadriver/intel-mediadriver.mk
index 8ce98ded8f..b661c2f9d6 100644
--- a/package/intel-mediadriver/intel-mediadriver.mk
+++ b/package/intel-mediadriver/intel-mediadriver.mk
@@ -6,7 +6,7 @@
 
 # based on https://software.intel.com/en-us/articles/build-and-debug-open-source-media-stack
 
-INTEL_MEDIADRIVER_VERSION = 26.4.3
+INTEL_MEDIADRIVER_VERSION = 26.4.4
 INTEL_MEDIADRIVER_SITE = https://github.com/intel/media-driver/archive
 INTEL_MEDIADRIVER_SOURCE= intel-media-$(INTEL_MEDIADRIVER_VERSION).tar.gz
 INTEL_MEDIADRIVER_LICENSE = MIT, BSD-3-Clause
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
